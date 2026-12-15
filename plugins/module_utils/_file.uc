// Copyright (c) 2026, Alexei Znamensky (@russoz)
// Copyright (c) 2017 Markus Weippert
// GNU General Public License v3.0+ (see LICENSE or https://www.gnu.org/licenses/gpl-3.0.txt)
// SPDX-License-Identifier: GPL-3.0-or-later

// _file.uc — helpers for modules managing filesystem objects. It covers the
// attributes such a module sets on what it writes, the directories it creates,
// the backup it takes before writing, the files it replaces, the digests it
// compares and the diff it reports:
//
//   import { FILE_COMMON_ARGS, backup_local, digest, is_link, replace_file, set_file_attributes } from '_file';

import { chmod, chown, error, lsdir, lstat, mkdir, open, rename, stat, unlink } from 'fs';
import { monotonic, process_id, Time } from '_basic';

// The parameters every module setting attributes on a file accepts. Spread it
// into the module's argument_spec:
//
//   argument_spec: { dest: { type: 'str', required: true }, ...FILE_COMMON_ARGS },
export const FILE_COMMON_ARGS = {
    owner:  { type: 'str' },
    group:  { type: 'str' },
    mode:   { type: 'str' },
    follow: { type: 'bool', default: false },
};

// ---- digests --------------------------------------------------------------

// Whether a command exists on the device. The answer is kept, since a module
// asks for the same few commands over and over.
let known_commands = {};
function have(module, cmd) {
    if (known_commands[cmd] == null)
        known_commands[cmd] = module.run_command([ 'command', '-v', cmd ]).rc == 0;

    return known_commands[cmd];
}

// The ucode digest module, or null when the device lacks the optional package
// ucode-mod-digest. require() raises on a missing module where import would
// stop the whole module from compiling.
function digest_module() {
    try {
        return require('digest');
    }
    catch (e) {
        return null;
    }
}

// The digest of a file as a hex string, computed with whichever tool the device
// carries. An empty string means no digest could be taken.
export function digest(module, alg, path) {
    let hash_file = digest_module()?.[`${alg}_file`];
    if (type(hash_file) == 'function')
        return hash_file(path) ?? '';

    let cmd = `${alg}sum`;

    if (have(module, cmd)) {
        let res = module.run_command([ cmd, '--', path ]);
        // The output is "<digest>  <path>".
        return res.rc == 0 ? split(trim(res.stdout), ' ')[0] : '';
    }

    if (have(module, 'openssl')) {
        let res = module.run_command([ 'openssl', 'dgst', '-hex', `-${alg}`, path ]);
        // The output is "<ALG>(<path>)= <digest>".
        let found = res.rc == 0 ? match(res.stdout, /= *([0-9a-fA-F]+)/) : null;
        return found != null ? found[1] : '';
    }

    return '';
};

// ---- backup ---------------------------------------------------------------

// Copy a file next to itself, under a name carrying the moment it was taken,
// and return the name of the copy. A file that is not there is not backed up,
// and the empty string says so.
export function backup_local(module, path) {
    if (stat(path) == null)
        return '';

    let now = localtime();
    let backup = sprintf('%s.%s.%04d-%02d-%02d@%02d:%02d:%02d~', path, process_id(),
                         now.year, now.mon, now.mday, now.hour, now.min, now.sec);

    module.run_command([ 'cp', '-a', '--', path, backup ], { check_rc: true });

    return backup;
};

// ---- replacing ------------------------------------------------------------

export function replace_file(path, content) {
    let info = stat(path);
    let now = Time(...monotonic());
    let tmp = sprintf('%s.ansible_tmp.%s.%d.%d', path, process_id(), now.epoch(), now.nsec());

    let file = open(tmp, 'wx', 0600);
    if (file == null)
        die(`cannot write ${path}`);

    let written = file.write(content) != null;
    if (!file.close() || !written ||
        (info != null && (!chmod(tmp, info.mode) || !chown(tmp, info.uid, info.gid))) ||
        (info == null && !chmod(tmp, 0644)) ||
        !rename(tmp, path)) {
        unlink(tmp);
        die(`cannot write ${path}`);
    }
};

// ---- attributes -----------------------------------------------------------

// The permissions as chmod(1) is to receive them. A numeric mode is read the
// way printf(1) reads it, which is what turns the 420 of a `mode: 0644` written
// unquoted in a playbook back into 0644. A symbolic mode such as u+rwx has no
// numeric reading and is passed on untouched.
function chmod_mode(mode) {
    if (!match(mode, /^[0-9]+$/))
        return mode;

    // A leading zero is the octal prefix it is in C.
    let base = substr(mode, 0, 1) == '0' ? 8 : 10;
    let value = 0;

    for (let i = 0; i < length(mode); i++) {
        let digit = ord(mode, i) - ord('0');
        if (digit < 0 || digit >= base)
            return mode;

        value = value * base + digit;
    }

    return sprintf('%04o', value);
}

// Whether the path is a symbolic link, rather than whatever it points at.
export function is_link(path) {
    let info = lstat(path);
    return info != null && info.type == 'link';
};

// Whether the path is a directory, or a symbolic link to one.
export function is_dir(path) {
    let info = stat(path);
    return info != null && info.type == 'directory';
};

// The ownership and permissions of a path - and, with `recurse`, of everything
// below it - for telling whether setting them changed anything.
function attributes_of(path, follow, recurse) {
    let info = follow ? stat(path) : lstat(path);
    if (info == null)
        return '';

    let attrs = sprintf('%d:%d:%04o', info.uid, info.gid, info.mode);
    if (recurse && info.type == 'directory') {
        for (let entry in sort(lsdir(path) ?? []))
            attrs += `\n${entry}=${attributes_of(`${path}/${entry}`, false, true)}`;
    }

    return attrs;
}

// Set the owner, group and mode the module was asked for on `path`. `overrides`
// replaces individual attributes, as a module giving a mode of its own to the
// directories it creates does, and may set `recurse` to apply them to
// everything below a directory as well. Nothing is set in check mode. Returns
// whether anything actually changed.
export function set_file_attributes(module, path, overrides) {
    if (module.check_mode)
        return false;

    let params = module.params;
    let attrs = {
        owner: params.owner,
        group: params.group,
        mode: params.mode,
        follow: params.follow,
        recurse: false,
        ...(overrides != null ? overrides : {}),
    };

    // A mode that reaches the module as a boolean stands for no mode at all.
    if (attrs.mode == 'False' || attrs.mode == 'false')
        attrs.mode = null;

    if (attrs.owner == null && attrs.group == null && attrs.mode == null)
        return false;

    let before = attributes_of(path, attrs.follow, attrs.recurse);
    // Without `follow`, the attributes belong to the link and not to its target.
    let on_link = attrs.follow ? [] : [ '-h' ];
    let recursive = attrs.recurse ? [ '-R' ] : [];

    if (attrs.owner != null) {
        let res = module.run_command([ 'chown', ...on_link, ...recursive, attrs.owner, '--', path ]);
        if (res.rc != 0)
            module.fail_json(`chown (${path}) failed: ${trim(res.stderr)}`);
    }

    if (attrs.group != null) {
        let res = module.run_command([ 'chgrp', ...on_link, ...recursive, attrs.group, '--', path ]);
        if (res.rc != 0)
            module.fail_json(`chgrp (${path}) failed: ${trim(res.stderr)}`);
    }

    // There is no mode to set on a link that is not being followed.
    if (attrs.mode != null && (attrs.follow || !is_link(path))) {
        let res = module.run_command([ 'chmod', ...recursive, chmod_mode(attrs.mode), '--', path ]);
        if (res.rc != 0)
            module.fail_json(`chmod (${path}) failed: ${trim(res.stderr)}`);
    }

    return before != attributes_of(path, attrs.follow, attrs.recurse);
};

// ---- directories ----------------------------------------------------------

// Create whichever of the directories leading to and including `path` are not
// there yet, giving each one the attributes set_file_attributes() would, with
// `overrides` applied the same way. Returns whether any directory was created.
export function make_dirs(module, path, overrides) {
    let created = substr(path, 0, 1) == '/' ? '' : '.';
    let changed = false;

    for (let part in split(path, '/')) {
        if (part == '')
            continue;

        created += `/${part}`;
        if (is_dir(created))
            continue;

        if (!mkdir(created))
            module.fail_json(`mkdir ${created}: ${error()}`);

        set_file_attributes(module, created, overrides);
        changed = true;
    }

    return changed;
};

// ---- diff -----------------------------------------------------------------

// One side of a diff, as a text ending in a single newline - or nothing at all,
// which is how a file that is not there is told apart from an empty one.
export function diff_side(text) {
    let content = rtrim(text, '\n');
    return content != '' ? `${content}\n` : '';
};
