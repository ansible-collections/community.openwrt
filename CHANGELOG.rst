===============================
Community OpenWrt Release Notes
===============================

.. contents:: Topics

v1.13.0
=======

Release Summary
---------------

Regular release with a bugfix and improvements.

This release drops support for OpenWrt 23.05 and ansible-core 2.19.

Minor Changes
-------------

- stat - compute checksums with the ``ucode-mod-digest`` package when it is installed (https://github.com/ansible-collections/community.openwrt/pull/363).
- ucode_action plugin utils - run fewer commands on the remote host for each task (https://github.com/ansible-collections/community.openwrt/pull/361).

Removed Features (previously deprecated)
----------------------------------------

- drop support for OpenWrt 23.05 (https://github.com/ansible-collections/community.openwrt/pull/358).
- drop support for ansible-core 2.19 (https://github.com/ansible-collections/community.openwrt/pull/359).

Bugfixes
--------

- copy - return the documented ``checksum`` when the device can compute SHA1 (https://github.com/ansible-collections/community.openwrt/pull/363).

v1.12.0
=======

Release Summary
---------------

Regular release with a bugfix and a feature.

Minor Changes
-------------

- lineinfile - replace the file atomically, so a failed write leaves the original file untouched (https://github.com/ansible-collections/community.openwrt/issues/349, https://github.com/ansible-collections/community.openwrt/pull/351).

Bugfixes
--------

- template - stop leaving an empty ``ansible-tmp-*`` directory on the target for every task; ``copy`` now reuses the remote tmpdir the template action already made (https://github.com/ansible-collections/community.openwrt/issues/353, https://github.com/ansible-collections/community.openwrt/pull/355).

New Modules
-----------

- community.openwrt.find - Return a list of files based on specific criteria on OpenWrt targets.

v1.11.0
=======

Release Summary
---------------

This is a regular release, with improvements and bugfixes. This release adds support for ansible-core 2.22.0.

Minor Changes
-------------

- apk - add ``latest`` to ``state`` to upgrade packages to their newest version (https://github.com/ansible-collections/community.openwrt/issues/340, https://github.com/ansible-collections/community.openwrt/pull/341).
- apk_feed - refactor the naming of temporary files (https://github.com/ansible-collections/community.openwrt/pull/335).
- apk_feed - refactor the replacement of files (https://github.com/ansible-collections/community.openwrt/pull/339).
- command - refactor the computation of the ``start``, ``end`` and ``delta`` return values (https://github.com/ansible-collections/community.openwrt/pull/335).
- group - refactor the naming of temporary files (https://github.com/ansible-collections/community.openwrt/pull/335).
- group - refactor the replacement of files (https://github.com/ansible-collections/community.openwrt/pull/339).
- opkg - add ``latest`` to ``state`` to upgrade packages to their newest version (https://github.com/ansible-collections/community.openwrt/issues/340, https://github.com/ansible-collections/community.openwrt/pull/341).

Bugfixes
--------

- command - report argument parsing errors and empty commands as unchanged failures without a return code, and omit the return code for directory change failures and commands skipped by ``creates`` or ``removes`` (https://github.com/ansible-collections/community.openwrt/pull/329).
- copy - in diff mode, a binary source or destination file is now reported as binary instead of having its contents included in the diff (https://github.com/ansible-collections/community.openwrt/issues/330, https://github.com/ansible-collections/community.openwrt/pull/331).
- ucode_action plugin utils - a module result that is not valid UTF-8 no longer makes the task fail (https://github.com/ansible-collections/community.openwrt/issues/330, https://github.com/ansible-collections/community.openwrt/pull/337).

v1.10.0
=======

Release Summary
---------------

Regular release with bugfixes, features, and three new modules.
This release introduces unit testing for ucode based on the utest framework.

Minor Changes
-------------

- command - refactor parameter names in function ``elapsed()`` (https://github.com/ansible-collections/community.openwrt/pull/325).
- init role - add ``openwrt_opkg_update_retries`` and ``openwrt_opkg_update_delay`` to retry failed ``opkg update`` runs (https://github.com/ansible-collections/community.openwrt/pull/323).
- init role - stop installing ``coreutils-base64`` and ``coreutils-md5sum`` as recommended packages (https://github.com/ansible-collections/community.openwrt/pull/321).

Bugfixes
--------

- command - preserve original command exit codes and standard error output (https://github.com/ansible-collections/community.openwrt/pull/326).
- group - do not share nor follow symlinks on the temporary file used to replace ``/etc/group`` and ``/etc/passwd`` (https://github.com/ansible-collections/community.openwrt/pull/310).

New Modules
-----------

- community.openwrt.apk_feed - Manage apk package feeds.
- community.openwrt.wg_interface - Manage WireGuard/AmneziaWG identity keys, interface UCI sections and WAN ingress firewall rules.
- community.openwrt.wg_peer - Manage WireGuard/AmneziaWG peer UCI sections.

v1.9.0
======

Release Summary
---------------

Regular bugfix and feature release. This is the first release based on ucode instead of shell scripts.

Minor Changes
-------------

- apk - accept a list of packages in the ``name`` option (https://github.com/ansible-collections/community.openwrt/pull/279).
- apk - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- apk - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- command - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- command - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- command - report ``start``, ``end``, and ``delta`` with microsecond precision (https://github.com/ansible-collections/community.openwrt/pull/298).
- copy - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/275).
- copy - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/275).
- file - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- file - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- group - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/276).
- group - parse ``/etc/group`` and ``/etc/passwd`` as musl does, and warn about the lines ignored in ``/etc/group`` (https://github.com/ansible-collections/community.openwrt/pull/307).
- group - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/276).
- lineinfile - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- lineinfile - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- nohup - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- nohup - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- opkg - accept a list of packages in the ``name`` option (https://github.com/ansible-collections/community.openwrt/pull/279).
- opkg - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- opkg - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- package_facts - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- package_facts - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- ping - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- ping - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/272).
- service - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- service - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- setup - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- setup - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- slurp - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- slurp - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- stat - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- stat - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- sysctl - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- sysctl - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- sysctl - use the result's own ``changed`` flag to decide whether to write the sysctl file and reload (https://github.com/ansible-collections/community.openwrt/pull/296).
- tempfile - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- tempfile - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/283).
- uci - add ``operations`` option to run several operations in order (https://github.com/ansible-collections/community.openwrt/pull/280).
- uci - add ``redact_keys`` option to hide values in the diff output (https://github.com/ansible-collections/community.openwrt/pull/280).
- uci - fail when the task passes unsupported parameters (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/280).
- uci - reimplement the module in ucode (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/280).
- ucode_action plugin utils - report failures to transfer a module or its module utils as transfer failures (https://github.com/ansible-collections/community.openwrt/pull/295).

Bugfixes
--------

- copy - pass the file path to the ``validate`` command as a single argument (https://github.com/ansible-collections/community.openwrt/pull/311).
- file - fix ``state=touch`` with ``follow`` and hard links with a relative ``src`` (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- group - change the GID of an existing group, along with the users having it as their primary group, instead of only reporting a change (https://github.com/ansible-collections/community.openwrt/pull/304).
- group - do not fail when the requested GID is unchanged but shared with another group (https://github.com/ansible-collections/community.openwrt/pull/304).
- group - do not report ``changed`` when the module fails (https://github.com/ansible-collections/community.openwrt/pull/304).
- group - reject ``state`` values other than ``absent`` and ``present`` (https://github.com/ansible-collections/community.openwrt/pull/304).
- group - reject group names that would corrupt ``/etc/group`` (https://github.com/ansible-collections/community.openwrt/pull/304).
- group - require ``gid`` when ``non_unique`` is set, whatever the ``state`` (https://github.com/ansible-collections/community.openwrt/pull/304).
- group - return ``gid`` and ``system`` as documented (https://github.com/ansible-collections/community.openwrt/pull/304).
- lineinfile - no longer report a diff when nothing is removed (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- slurp - fail on directories and always return ``content`` (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/284).
- stat - honor ``follow`` and return ``dev`` (https://github.com/ansible-collections/community.openwrt/issues/261, https://github.com/ansible-collections/community.openwrt/pull/288).
- ucode_action plugin utils - mark hosts as unreachable when the connection fails, instead of failing the task (https://github.com/ansible-collections/community.openwrt/issues/240, https://github.com/ansible-collections/community.openwrt/pull/312).
- ucode_action plugin utils - stop leaving a remote temporary directory behind on the target after each ``community.openwrt.copy`` or ``community.openwrt.template`` task (https://github.com/ansible-collections/community.openwrt/pull/303).

New Modules
-----------

- community.openwrt.ucode_wrapper - Internal wrapper module for OpenWrt ucode\-based modules.

v1.8.0
======

Release Summary
---------------

Regular release.

Minor Changes
-------------

- package_facts - avoid a shellcheck ``SC2319`` warning when capturing a test's exit status (https://github.com/ansible-collections/community.openwrt/pull/266).
- setup - avoid a shellcheck ``SC2319`` warning when capturing a test's exit status (https://github.com/ansible-collections/community.openwrt/pull/266).

Bugfixes
--------

- uci - compare the current value before setting a scalar or dict option, so that ``command=set``, ``command=ensure`` and ``command=section`` are idempotent (https://github.com/ansible-collections/community.openwrt/issues/262, https://github.com/ansible-collections/community.openwrt/pull/263).

v1.7.0
======

Release Summary
---------------

Regular release. One new feature and two bugfixes.

Minor Changes
-------------

- opkg - add ``conf_file`` parameter to pass ``--conf`` to opkg install and update invocations (https://github.com/ansible-collections/community.openwrt/issues/239, https://github.com/ansible-collections/community.openwrt/pull/248).

Bugfixes
--------

- init role - do not suppress real module failures when checking for opkg/apk availability (https://github.com/ansible-collections/community.openwrt/issues/250, https://github.com/ansible-collections/community.openwrt/pull/253).
- template action plugin - work around an ansible-core change that made this action ignore ``failed_when`` (https://github.com/ansible-collections/community.openwrt/issues/252, https://github.com/ansible-collections/community.openwrt/pull/254).

v1.6.0
======

Release Summary
---------------

Regular release.

Minor Changes
-------------

- uci - add ``find_all`` to the Python module metadata command choices and return its matches in ``result_list`` (https://github.com/ansible-collections/community.openwrt/pull/242).

v1.5.0
======

Release Summary
---------------

Regular release.

Minor Changes
-------------

- apk - add option ``allow_untrusted`` to be able to install local packages (https://github.com/ansible-collections/community.openwrt/issues/195, https://github.com/ansible-collections/community.openwrt/pull/224)

v1.4.0
======

Release Summary
---------------

Regular release.

Minor Changes
-------------

- copy action plugin - declare ``_file`` shell module utils dependency (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- file action plugin - declare ``_file`` shell module utils dependency (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- lineinfile action plugin - declare ``_file`` shell module utils dependency (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- openwrt_action plugin utils - add shell ``module_utils`` support, allowing action plugins to declare shell libraries that are transferred to the remote node and sourced before the module script runs (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- slurp action plugin - declare ``_file`` shell module utils dependency (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- stat action plugin - declare ``_file`` shell module utils dependency (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- uci action plugin - declare ``_file`` shell module utils dependency (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).
- wrapper - refactor into a thin bootstrapper that sources each entry in ``_openwrt_libs`` before executing the module; all shared framework code moved to ``module_utils/_core.sh`` (https://github.com/ansible-collections/community.openwrt/issues/44, https://github.com/ansible-collections/community.openwrt/pull/233).

v1.3.0
======

Release Summary
---------------

Regular and bugfix release. This release include one braking change in the setup module.

Minor Changes
-------------

- init role - improve error-handling when no package manager is found (https://github.com/ansible-collections/community.openwrt/issues/204, https://github.com/ansible-collections/community.openwrt/pull/207).
- package_facts - move initialization code to ``init()`` function (https://github.com/ansible-collections/community.openwrt/pull/191).
- uci - move initialization code to ``init()`` function (https://github.com/ansible-collections/community.openwrt/pull/191).

Breaking Changes / Porting Guide
--------------------------------

- setup - sensitive wireless credentials are now redacted from the ``openwrt_wireless`` facts by default unless ``expose_secrets=true`` option is passed (https://github.com/ansible-collections/community.openwrt/issues/38, https://github.com/ansible-collections/community.openwrt/pull/211).

Bugfixes
--------

- copy - fix vault-encrypted source files being transferred to the remote without decryption (https://github.com/ansible-collections/community.openwrt/issues/201).
- copy - implement diff mode, which was declared as supported but never produced diff output (https://github.com/ansible-collections/community.openwrt/issues/209, https://github.com/ansible-collections/community.openwrt/pull/219).
- roles/common - use ``community.openwrt.wait_for_connection`` in the ``Wait for connection`` handler to avoid the ``python3 not found`` failure (https://github.com/ansible-collections/community.openwrt/issues/196, https://github.com/ansible-collections/community.openwrt/pull/218).
- uci - fix ``command=find`` returning a generic "Unknown error." message and omitting ``result`` when no matching section is found (https://github.com/ansible-collections/community.openwrt/issues/170, https://github.com/ansible-collections/community.openwrt/pull/210).

v1.2.0
======

Release Summary
---------------

Regular and bugfix release.

Minor Changes
-------------

- copy action plugin - remove redundant code (https://github.com/ansible-collections/community.openwrt/pull/192).
- openwrt_action plugin utils - remove redundant code (https://github.com/ansible-collections/community.openwrt/pull/192).

Bugfixes
--------

- copy - fix destination file name if ``dest`` is a directory (https://github.com/ansible-collections/community.openwrt/pull/165).
- openwrt_action plugin utils - exception classes were not calling the parent's constructor correctly (https://github.com/ansible-collections/community.openwrt/pull/161).

New Modules
-----------

- community.openwrt.group - Add or remove groups.

v1.1.0
======

Release Summary
---------------

See https://github.com/ansible-collections/community.openwrt/blob/main/CHANGELOG.md for all changes.

Minor Changes
-------------

- init role - enable check mode in the task checking package manager compatibility (https://github.com/ansible-collections/community.openwrt/pull/136).
- nohup - use ``init()`` function to declare parameters (https://github.com/ansible-collections/community.openwrt/pull/131).
- setup - collect ``ansible_date_time`` facts as well (https://github.com/ansible-collections/community.openwrt/issues/52, https://github.com/ansible-collections/community.openwrt/pull/138).
- setup - report ``ansible_pkg_mgr`` fact with the detected package manager used (https://github.com/ansible-collections/community.openwrt/pull/136).

Bugfixes
--------

- ping - module code must indicate it does not support check mode (https://github.com/ansible-collections/community.openwrt/pull/132).
- setup - generate an empty factoid when the underlying command ``ubus call`` returns empty (https://github.com/ansible-collections/community.openwrt/issues/149, https://github.com/ansible-collections/community.openwrt/pull/151).

New Modules
-----------

- community.openwrt.package_facts - Gather package facts in OpenWrt systems.
- community.openwrt.tempfile - Creates temporary files and directories on OpenWrt nodes.

v1.0.0
======

Release Summary
---------------

First GA release of the community.openwrt collection.

v0.4.0
======

Release Summary
---------------

Establish mechanism for integration testing.
Add support to the ``apk`` package manager.
Modules now have lifecycle functions ``init()`` and ``validate()``.

Minor Changes
-------------

- command - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- copy - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- file - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- lineinfile - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- opkg - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- service - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- slurp - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- stat - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- sysctl - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- uci - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).
- wrapper - use functions ``init()`` and ``validate()`` (https://github.com/ansible-collections/community.openwrt/issues/47, https://github.com/ansible-collections/community.openwrt/pull/67).

New Modules
-----------

- community.openwrt.apk - Manage packages with apk on OpenWrt.

v0.3.0
======

Release Summary
---------------

Add ``.devcontainer`` setup.
Create User and Module Dev Guides.
Generate collection docs in GitHub.
Simplify collection-level molecule tests.
Rename setup role to ``community.openwrt.init``.

v0.2.0
======

Release Summary
---------------

Use action plugins to "wrap" shell-based modules.
Update ``build_ignore`` in ``galaxy.yml``.
Move module docs to ``.py`` files.
Mark ``shell=ash`` for ``shellcheck``.

Minor Changes
-------------

- command - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- command action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- copy - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- copy action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- file - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- file action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- lineinfile - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- lineinfile action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- nohup - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- nohup action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- openwrt_action plugin utils - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- opkg - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- opkg action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- ping - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- ping action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- service - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- service action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- setup - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- setup action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- slurp - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- slurp action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- stat - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- stat action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- sysctl - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- sysctl action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- uci - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- uci action plugin - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).
- wrapper - revamp the shell wrapping mechanism (https://github.com/ansible-collections/community.openwrt/pull/14).

v0.1.0
======

Release Summary
---------------

This is the first release of the ``community.openwrt`` collection.
The code in this collection was mostly brought over from gekmihesg.openwrt (Ansible role).
