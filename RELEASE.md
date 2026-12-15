<!--
Copyright (c) Ansible Project
GNU General Public License v3.0+ (see LICENSES/GPL-3.0-or-later.txt or https://www.gnu.org/licenses/gpl-3.0.txt)
SPDX-License-Identifier: GPL-3.0-or-later
-->

# Release Process

The release process is fairly automated, but it still requires a human to check and verify the state at some checkpoints.

The process to release version `x.y.z` is as follows:

1. `nox -e release -- x.y.z` - this step also requires a release changelog fragment `changelogs/fragments/x.y.z.yml`
2. Open the PR that is generated. Wait for the tests to pass and merge.
3. After the PR is merged, wait for all the workflows in `main` to complete
4. `nox -e tag -- x.y.z`
5. Wait for Zuul to complete the release. If it fails and Zuul needs to be triggered again, use `nox -e tag -- x.y.z --retag`.
6. `nox -e github_release -- x.y.z`
7. `nox -e bump_version -- x.y.z`
8. Wait for all the workflows in `main` to complete, so the docs are published for the new version
9. Announce in [Ansible forum](https://forum.ansible.com) (optional)
10. Announce in Ansible Bullhorn
11. Announce in [OpenWrt forum](https://forum.openwrt.org)
12. Update [Release History](https://github.com/ansible-collections/community.openwrt/issues/100).
    Use "Ansible collection community.openwrt" in that context. See the [comments in the 1.9.0 announcement](https://forum.openwrt.org/t/release-announcement-ansible-collection-community-openwrt-1-9-0-powered-by-ucode/254234).

## Automated release

`nox -e release_process -- x.y.z [<next_version>]` runs steps 1 to 8 in one go:

- creates the release PR, waits for its workflows to pass and squash-merges it;
- waits for the workflows on `main`, then tags the merge commit;
- waits for the Zuul release job and for `x.y.z` to appear on Galaxy, retagging once if the job fails or does not finish in time;
- creates the GitHub release and bumps the version;
- waits for the workflows on `main` triggered by the version bump.

Steps already done are skipped, so after any stop (fragment to edit, failed workflow, timeout), fix the problem and run the same command again.
Steps 9 to 12 remain manual; the session lists them at the end.
Polling can be tuned with `--interval`, `--timeout` and `--zuul-timeout` (in seconds).
