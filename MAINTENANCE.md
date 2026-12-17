<!--
Copyright (c) Ansible Project
GNU General Public License v3.0+ (see LICENSES/GPL-3.0-or-later.txt or https://www.gnu.org/licenses/gpl-3.0.txt)
SPDX-License-Identifier: GPL-3.0-or-later
-->

# Release and Maintenance

This document describes _how_ and _when_ community.openwrt is released and maintained.

The policies written here are meant more as guidelines than as strict rules; objective results, flexibility, and adaptability are to be valued over compliance.

These policies become effective after the release of community.openwrt 1.0.0.

## Versioning

- This collection uses [Semantic Versioning](https://semver.org/), though the policies below bend its rules in one place: End of Life ansible-core versions are dropped in minor releases.
- `galaxy.yml` in the `main` branch will always contain the `version` of the **next** major or minor release. It will be updated right after a release.
- `version_added` needs to be used for every new feature and module/plugin, and needs to coincide with the next minor/major release version. (This will eventually be enforced by CI.)

## Collection Releases

### Major versions

Major releases mark changes in the OpenWrt release lines supported by the collection. A major release of the
collection follows each new OpenWrt major release, even if supporting it requires no breaking changes.

Exact timing will be confirmed by RMs in the
[Release History](https://github.com/ansible-collections/community.openwrt/issues/100) issue in GitHub.

Upon releasing a major version, support is updated:

- **OpenWrt:** support only the release lines supported by OpenWrt: add the new OpenWrt major release, and drop the
  release lines that have reached End of Life.
  - Release candidates (rc) of an upcoming OpenWrt major release may be added to the automated tests at any time,
    including in minor releases, at the discretion of the RMs. This is testing only: the release line becomes
    supported with the major release that follows its official release, which replaces the rc in the tests.
  - The automated tests use OpenWrt images with their full version number, including service release numbers (see below for the reference about their numbering scheme). The service number for those images will be updated to match the last available release, but that will happen on a best-effort basis. At any given time, the collection might be testing against one or two service releases prior to the latest one.
- **ansible-core:** drop support for all versions that are End of Life.
- **community.openwrt:** drop support for all previous major versions of the collection.
  - Previous major versions do not receive routine bugfixes or feature backports.
  - Exceptionally, RMs may decide to backport fixes for severe regressions or security issues.

### Minor versions

The collection will release minor versions periodically, between major versions.

- RMs aim to release approximately every two weeks.
- RMs may skip a minor release if there were no user-facing features or bugfixes in the previous period.

Upon releasing a minor version, support is updated:

- **OpenWrt:** no change; OpenWrt release lines are only added or dropped in major releases. Release candidates may
  be added to the automated tests (see above).
- **ansible-core:** drop support for all versions that are End of Life.

### Patch versions

- Patch versions (`x.y.z`) are released only when strictly necessary — the intended frequency is _never_.
- They are reserved for packaging failures, major breakage, or security issues that cannot wait for the next minor release.

## Deprecation policy

- Deprecations are done by version number (not by date).
- New deprecations can be added during every minor release, under the condition that they **do not break backwards compatibility**.
- A deprecated feature can only be removed in a major release.
- The first major release after a deprecation is eligible for removal only if at least 12 months have passed since the first published collection version containing that deprecation.
- If the 12-month threshold is not yet reached at that major release, removal is deferred to a later major release.
- Because major releases are aligned with OpenWrt, and OpenWrt does not publish a fixed release schedule, there is no guaranteed maximum time to removal.

### Caveats

- Modules in community.openwrt are written in ucode, which cannot deprecate parameters through the argument specification. Each deprecation is raised explicitly in the module code, and is reported to users by ansible-core as a regular deprecation warning.

## Collection Release Process

The collection uses the [Releasing collections without release branches](https://docs.ansible.com/projects/ansible/latest/community/collection_contributors/collection_release_without_branches.html)
process.

## Changelogs

Per the process mentioned above, changelogs are generated using the [antsibull-changelog](https://github.com/ansible-community/antsibull-changelog) tool. Check its documentation for details.

Changelogs are added as [fragments](https://docs.ansible.com/ansible/devel/community/development_process.html#changelogs-how-to), following the rules:

- Fragments MUST NOT be added for new module PRs and new plugin PRs.
- Fragments MUST NOT be added for PRs that only affect docs or tests.
- All other changes MUST provide a changelog fragment.
  - Exception: fixing/extending a feature that already has a changelog fragment and has not yet been released. Such PRs **must** always link to the original PR(s) they update.
  - Use your common sense!
- The `(x+1).0.0` changelog continues the `x.0.0` changelog.
- The `x.y.0` changelog with `y > 0` continues the `x.0.0` changelog.
- The `x.y.z` changelog with `z > 0` continues the `x.y.0` changelog.
- Changelogs do not contain previous major releases, and only use the `ancestor` feature (in `changelogs/changelog.yaml`) to point to the previous major release.
- Changelog fragments are removed after a release is made.

## External Dependencies

The collection is affected by many direct and indirect dependencies, but especially by the OpenWrt and ansible-core projects.

The purpose of this section is to establish context about these dependencies' release and support policies.
This section is merely descriptive of these external dependencies and does not establish any specific policy.
However, major events in those projects might prompt adjustments or other ad hoc actions related to community.openwrt releases.

### OpenWrt

The [OpenWrt project](https://openwrt.org/) does not follow a fixed schedule, but it has a [Support Status](https://openwrt.org/docs/guide-developer/security#support_status) documentation.
The project has its own version numbering scheme, as stated in its [Release history](https://openwrt.org/about/history#release_history) documentation.

It typically rolls out one release (major version) per year, and a number of service releases as needed during the lifetime of that release. Historically, the actual release happens a number of months after that stable branch numbering.

Per the project rules, only one stable release is supported at a time, until the next major release is published; all older releases are **End of Life**
(see the [announcement](https://lists.openwrt.org/pipermail/openwrt-announce/2026-December/000091.html) of this policy).

### ansible-core

The project is governed by a [flexible release cycle](https://docs.ansible.com/projects/ansible/latest/reference_appendices/release_and_maintenance.html#ansible-core-release-cycle). It uses Semantic Versioning.

Typically, it releases two minor versions per year. As indicated, the schedule is flexible, and the plans for upcoming releases are usually found in the [ansible-core Roadmaps](https://docs.ansible.com/projects/ansible/latest/roadmap/ansible_core_roadmap_index.html#ansible-core-roadmaps).

Per the project rules, the last three releases are supported with bug and security fixes.
