# Community OpenWrt Release Notes

**Topics**

- <a href="#v1-13-0">v1\.13\.0</a>
    - <a href="#release-summary">Release Summary</a>
    - <a href="#minor-changes">Minor Changes</a>
    - <a href="#removed-features-previously-deprecated">Removed Features \(previously deprecated\)</a>
    - <a href="#bugfixes">Bugfixes</a>
- <a href="#v1-12-0">v1\.12\.0</a>
    - <a href="#release-summary-1">Release Summary</a>
    - <a href="#minor-changes-1">Minor Changes</a>
    - <a href="#bugfixes-1">Bugfixes</a>
    - <a href="#new-modules">New Modules</a>
- <a href="#v1-11-0">v1\.11\.0</a>
    - <a href="#release-summary-2">Release Summary</a>
    - <a href="#minor-changes-2">Minor Changes</a>
    - <a href="#bugfixes-2">Bugfixes</a>
- <a href="#v1-10-0">v1\.10\.0</a>
    - <a href="#release-summary-3">Release Summary</a>
    - <a href="#minor-changes-3">Minor Changes</a>
    - <a href="#bugfixes-3">Bugfixes</a>
    - <a href="#new-modules-1">New Modules</a>
- <a href="#v1-9-0">v1\.9\.0</a>
    - <a href="#release-summary-4">Release Summary</a>
    - <a href="#minor-changes-4">Minor Changes</a>
    - <a href="#bugfixes-4">Bugfixes</a>
    - <a href="#new-modules-2">New Modules</a>
- <a href="#v1-8-0">v1\.8\.0</a>
    - <a href="#release-summary-5">Release Summary</a>
    - <a href="#minor-changes-5">Minor Changes</a>
    - <a href="#bugfixes-5">Bugfixes</a>
- <a href="#v1-7-0">v1\.7\.0</a>
    - <a href="#release-summary-6">Release Summary</a>
    - <a href="#minor-changes-6">Minor Changes</a>
    - <a href="#bugfixes-6">Bugfixes</a>
- <a href="#v1-6-0">v1\.6\.0</a>
    - <a href="#release-summary-7">Release Summary</a>
    - <a href="#minor-changes-7">Minor Changes</a>
- <a href="#v1-5-0">v1\.5\.0</a>
    - <a href="#release-summary-8">Release Summary</a>
    - <a href="#minor-changes-8">Minor Changes</a>
- <a href="#v1-4-0">v1\.4\.0</a>
    - <a href="#release-summary-9">Release Summary</a>
    - <a href="#minor-changes-9">Minor Changes</a>
- <a href="#v1-3-0">v1\.3\.0</a>
    - <a href="#release-summary-10">Release Summary</a>
    - <a href="#minor-changes-10">Minor Changes</a>
    - <a href="#breaking-changes--porting-guide">Breaking Changes / Porting Guide</a>
    - <a href="#bugfixes-7">Bugfixes</a>
- <a href="#v1-2-0">v1\.2\.0</a>
    - <a href="#release-summary-11">Release Summary</a>
    - <a href="#minor-changes-11">Minor Changes</a>
    - <a href="#bugfixes-8">Bugfixes</a>
    - <a href="#new-modules-3">New Modules</a>
- <a href="#v1-1-0">v1\.1\.0</a>
    - <a href="#release-summary-12">Release Summary</a>
    - <a href="#minor-changes-12">Minor Changes</a>
    - <a href="#bugfixes-9">Bugfixes</a>
    - <a href="#new-modules-4">New Modules</a>
- <a href="#v1-0-0">v1\.0\.0</a>
    - <a href="#release-summary-13">Release Summary</a>
- <a href="#v0-4-0">v0\.4\.0</a>
    - <a href="#release-summary-14">Release Summary</a>
    - <a href="#minor-changes-13">Minor Changes</a>
    - <a href="#new-modules-5">New Modules</a>
- <a href="#v0-3-0">v0\.3\.0</a>
    - <a href="#release-summary-15">Release Summary</a>
- <a href="#v0-2-0">v0\.2\.0</a>
    - <a href="#release-summary-16">Release Summary</a>
    - <a href="#minor-changes-14">Minor Changes</a>
- <a href="#v0-1-0">v0\.1\.0</a>
    - <a href="#release-summary-17">Release Summary</a>

<a id="v1-13-0"></a>
## v1\.13\.0

<a id="release-summary"></a>
### Release Summary

Regular release with a bugfix and improvements\.

This release drops support for OpenWrt 23\.05 and ansible\-core 2\.19\.

<a id="minor-changes"></a>
### Minor Changes

* stat \- compute checksums with the <code>ucode\-mod\-digest</code> package when it is installed \([https\://github\.com/ansible\-collections/community\.openwrt/pull/363](https\://github\.com/ansible\-collections/community\.openwrt/pull/363)\)\.
* ucode\_action plugin utils \- run fewer commands on the remote host for each task \([https\://github\.com/ansible\-collections/community\.openwrt/pull/361](https\://github\.com/ansible\-collections/community\.openwrt/pull/361)\)\.

<a id="removed-features-previously-deprecated"></a>
### Removed Features \(previously deprecated\)

* drop support for OpenWrt 23\.05 \([https\://github\.com/ansible\-collections/community\.openwrt/pull/358](https\://github\.com/ansible\-collections/community\.openwrt/pull/358)\)\.
* drop support for ansible\-core 2\.19 \([https\://github\.com/ansible\-collections/community\.openwrt/pull/359](https\://github\.com/ansible\-collections/community\.openwrt/pull/359)\)\.

<a id="bugfixes"></a>
### Bugfixes

* copy \- return the documented <code>checksum</code> when the device can compute SHA1 \([https\://github\.com/ansible\-collections/community\.openwrt/pull/363](https\://github\.com/ansible\-collections/community\.openwrt/pull/363)\)\.

<a id="v1-12-0"></a>
## v1\.12\.0

<a id="release-summary-1"></a>
### Release Summary

Regular release with a bugfix and a feature\.

<a id="minor-changes-1"></a>
### Minor Changes

* lineinfile \- replace the file atomically\, so a failed write leaves the original file untouched \([https\://github\.com/ansible\-collections/community\.openwrt/issues/349](https\://github\.com/ansible\-collections/community\.openwrt/issues/349)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/351](https\://github\.com/ansible\-collections/community\.openwrt/pull/351)\)\.

<a id="bugfixes-1"></a>
### Bugfixes

* template \- stop leaving an empty <code>ansible\-tmp\-\*</code> directory on the target for every task\; <code>copy</code> now reuses the remote tmpdir the template action already made \([https\://github\.com/ansible\-collections/community\.openwrt/issues/353](https\://github\.com/ansible\-collections/community\.openwrt/issues/353)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/355](https\://github\.com/ansible\-collections/community\.openwrt/pull/355)\)\.

<a id="new-modules"></a>
### New Modules

* community\.openwrt\.find \- Return a list of files based on specific criteria on OpenWrt targets\.

<a id="v1-11-0"></a>
## v1\.11\.0

<a id="release-summary-2"></a>
### Release Summary

This is a regular release\, with improvements and bugfixes\. This release adds support for ansible\-core 2\.22\.0\.

<a id="minor-changes-2"></a>
### Minor Changes

* apk \- add <code>latest</code> to <code>state</code> to upgrade packages to their newest version \([https\://github\.com/ansible\-collections/community\.openwrt/issues/340](https\://github\.com/ansible\-collections/community\.openwrt/issues/340)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/341](https\://github\.com/ansible\-collections/community\.openwrt/pull/341)\)\.
* apk\_feed \- refactor the naming of temporary files \([https\://github\.com/ansible\-collections/community\.openwrt/pull/335](https\://github\.com/ansible\-collections/community\.openwrt/pull/335)\)\.
* apk\_feed \- refactor the replacement of files \([https\://github\.com/ansible\-collections/community\.openwrt/pull/339](https\://github\.com/ansible\-collections/community\.openwrt/pull/339)\)\.
* command \- refactor the computation of the <code>start</code>\, <code>end</code> and <code>delta</code> return values \([https\://github\.com/ansible\-collections/community\.openwrt/pull/335](https\://github\.com/ansible\-collections/community\.openwrt/pull/335)\)\.
* group \- refactor the naming of temporary files \([https\://github\.com/ansible\-collections/community\.openwrt/pull/335](https\://github\.com/ansible\-collections/community\.openwrt/pull/335)\)\.
* group \- refactor the replacement of files \([https\://github\.com/ansible\-collections/community\.openwrt/pull/339](https\://github\.com/ansible\-collections/community\.openwrt/pull/339)\)\.
* opkg \- add <code>latest</code> to <code>state</code> to upgrade packages to their newest version \([https\://github\.com/ansible\-collections/community\.openwrt/issues/340](https\://github\.com/ansible\-collections/community\.openwrt/issues/340)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/341](https\://github\.com/ansible\-collections/community\.openwrt/pull/341)\)\.

<a id="bugfixes-2"></a>
### Bugfixes

* command \- report argument parsing errors and empty commands as unchanged failures without a return code\, and omit the return code for directory change failures and commands skipped by <code>creates</code> or <code>removes</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/329](https\://github\.com/ansible\-collections/community\.openwrt/pull/329)\)\.
* copy \- in diff mode\, a binary source or destination file is now reported as binary instead of having its contents included in the diff \([https\://github\.com/ansible\-collections/community\.openwrt/issues/330](https\://github\.com/ansible\-collections/community\.openwrt/issues/330)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/331](https\://github\.com/ansible\-collections/community\.openwrt/pull/331)\)\.
* ucode\_action plugin utils \- a module result that is not valid UTF\-8 no longer makes the task fail \([https\://github\.com/ansible\-collections/community\.openwrt/issues/330](https\://github\.com/ansible\-collections/community\.openwrt/issues/330)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/337](https\://github\.com/ansible\-collections/community\.openwrt/pull/337)\)\.

<a id="v1-10-0"></a>
## v1\.10\.0

<a id="release-summary-3"></a>
### Release Summary

Regular release with bugfixes\, features\, and three new modules\.
This release introduces unit testing for ucode based on the utest framework\.

<a id="minor-changes-3"></a>
### Minor Changes

* command \- refactor parameter names in function <code>elapsed\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/325](https\://github\.com/ansible\-collections/community\.openwrt/pull/325)\)\.
* init role \- add <code>openwrt\_opkg\_update\_retries</code> and <code>openwrt\_opkg\_update\_delay</code> to retry failed <code>opkg update</code> runs \([https\://github\.com/ansible\-collections/community\.openwrt/pull/323](https\://github\.com/ansible\-collections/community\.openwrt/pull/323)\)\.
* init role \- stop installing <code>coreutils\-base64</code> and <code>coreutils\-md5sum</code> as recommended packages \([https\://github\.com/ansible\-collections/community\.openwrt/pull/321](https\://github\.com/ansible\-collections/community\.openwrt/pull/321)\)\.

<a id="bugfixes-3"></a>
### Bugfixes

* command \- preserve original command exit codes and standard error output \([https\://github\.com/ansible\-collections/community\.openwrt/pull/326](https\://github\.com/ansible\-collections/community\.openwrt/pull/326)\)\.
* group \- do not share nor follow symlinks on the temporary file used to replace <code>/etc/group</code> and <code>/etc/passwd</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/310](https\://github\.com/ansible\-collections/community\.openwrt/pull/310)\)\.

<a id="new-modules-1"></a>
### New Modules

* community\.openwrt\.apk\_feed \- Manage apk package feeds\.
* community\.openwrt\.wg\_interface \- Manage WireGuard/AmneziaWG identity keys\, interface UCI sections and WAN ingress firewall rules\.
* community\.openwrt\.wg\_peer \- Manage WireGuard/AmneziaWG peer UCI sections\.

<a id="v1-9-0"></a>
## v1\.9\.0

<a id="release-summary-4"></a>
### Release Summary

Regular bugfix and feature release\. This is the first release based on ucode instead of shell scripts\.

<a id="minor-changes-4"></a>
### Minor Changes

* apk \- accept a list of packages in the <code>name</code> option \([https\://github\.com/ansible\-collections/community\.openwrt/pull/279](https\://github\.com/ansible\-collections/community\.openwrt/pull/279)\)\.
* apk \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* apk \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* command \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* command \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* command \- report <code>start</code>\, <code>end</code>\, and <code>delta</code> with microsecond precision \([https\://github\.com/ansible\-collections/community\.openwrt/pull/298](https\://github\.com/ansible\-collections/community\.openwrt/pull/298)\)\.
* copy \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/275](https\://github\.com/ansible\-collections/community\.openwrt/pull/275)\)\.
* copy \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/275](https\://github\.com/ansible\-collections/community\.openwrt/pull/275)\)\.
* file \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* file \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* group \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/276](https\://github\.com/ansible\-collections/community\.openwrt/pull/276)\)\.
* group \- parse <code>/etc/group</code> and <code>/etc/passwd</code> as musl does\, and warn about the lines ignored in <code>/etc/group</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/307](https\://github\.com/ansible\-collections/community\.openwrt/pull/307)\)\.
* group \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/276](https\://github\.com/ansible\-collections/community\.openwrt/pull/276)\)\.
* lineinfile \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* lineinfile \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* nohup \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* nohup \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* opkg \- accept a list of packages in the <code>name</code> option \([https\://github\.com/ansible\-collections/community\.openwrt/pull/279](https\://github\.com/ansible\-collections/community\.openwrt/pull/279)\)\.
* opkg \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* opkg \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* package\_facts \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* package\_facts \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* ping \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* ping \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/272](https\://github\.com/ansible\-collections/community\.openwrt/pull/272)\)\.
* service \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* service \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* setup \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* setup \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* slurp \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* slurp \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* stat \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* stat \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* sysctl \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* sysctl \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* sysctl \- use the result\'s own <code>changed</code> flag to decide whether to write the sysctl file and reload \([https\://github\.com/ansible\-collections/community\.openwrt/pull/296](https\://github\.com/ansible\-collections/community\.openwrt/pull/296)\)\.
* tempfile \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* tempfile \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/283](https\://github\.com/ansible\-collections/community\.openwrt/pull/283)\)\.
* uci \- add <code>operations</code> option to run several operations in order \([https\://github\.com/ansible\-collections/community\.openwrt/pull/280](https\://github\.com/ansible\-collections/community\.openwrt/pull/280)\)\.
* uci \- add <code>redact\_keys</code> option to hide values in the diff output \([https\://github\.com/ansible\-collections/community\.openwrt/pull/280](https\://github\.com/ansible\-collections/community\.openwrt/pull/280)\)\.
* uci \- fail when the task passes unsupported parameters \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/280](https\://github\.com/ansible\-collections/community\.openwrt/pull/280)\)\.
* uci \- reimplement the module in ucode \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/280](https\://github\.com/ansible\-collections/community\.openwrt/pull/280)\)\.
* ucode\_action plugin utils \- report failures to transfer a module or its module utils as transfer failures \([https\://github\.com/ansible\-collections/community\.openwrt/pull/295](https\://github\.com/ansible\-collections/community\.openwrt/pull/295)\)\.

<a id="bugfixes-4"></a>
### Bugfixes

* copy \- pass the file path to the <code>validate</code> command as a single argument \([https\://github\.com/ansible\-collections/community\.openwrt/pull/311](https\://github\.com/ansible\-collections/community\.openwrt/pull/311)\)\.
* file \- fix <code>state\=touch</code> with <code>follow</code> and hard links with a relative <code>src</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* group \- change the GID of an existing group\, along with the users having it as their primary group\, instead of only reporting a change \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* group \- do not fail when the requested GID is unchanged but shared with another group \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* group \- do not report <code>changed</code> when the module fails \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* group \- reject <code>state</code> values other than <code>absent</code> and <code>present</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* group \- reject group names that would corrupt <code>/etc/group</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* group \- require <code>gid</code> when <code>non\_unique</code> is set\, whatever the <code>state</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* group \- return <code>gid</code> and <code>system</code> as documented \([https\://github\.com/ansible\-collections/community\.openwrt/pull/304](https\://github\.com/ansible\-collections/community\.openwrt/pull/304)\)\.
* lineinfile \- no longer report a diff when nothing is removed \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* slurp \- fail on directories and always return <code>content</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/284](https\://github\.com/ansible\-collections/community\.openwrt/pull/284)\)\.
* stat \- honor <code>follow</code> and return <code>dev</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/261](https\://github\.com/ansible\-collections/community\.openwrt/issues/261)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/288](https\://github\.com/ansible\-collections/community\.openwrt/pull/288)\)\.
* ucode\_action plugin utils \- mark hosts as unreachable when the connection fails\, instead of failing the task \([https\://github\.com/ansible\-collections/community\.openwrt/issues/240](https\://github\.com/ansible\-collections/community\.openwrt/issues/240)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/312](https\://github\.com/ansible\-collections/community\.openwrt/pull/312)\)\.
* ucode\_action plugin utils \- stop leaving a remote temporary directory behind on the target after each <code>community\.openwrt\.copy</code> or <code>community\.openwrt\.template</code> task \([https\://github\.com/ansible\-collections/community\.openwrt/pull/303](https\://github\.com/ansible\-collections/community\.openwrt/pull/303)\)\.

<a id="new-modules-2"></a>
### New Modules

* community\.openwrt\.ucode\_wrapper \- Internal wrapper module for OpenWrt ucode\-based modules\.

<a id="v1-8-0"></a>
## v1\.8\.0

<a id="release-summary-5"></a>
### Release Summary

Regular release\.

<a id="minor-changes-5"></a>
### Minor Changes

* package\_facts \- avoid a shellcheck <code>SC2319</code> warning when capturing a test\'s exit status \([https\://github\.com/ansible\-collections/community\.openwrt/pull/266](https\://github\.com/ansible\-collections/community\.openwrt/pull/266)\)\.
* setup \- avoid a shellcheck <code>SC2319</code> warning when capturing a test\'s exit status \([https\://github\.com/ansible\-collections/community\.openwrt/pull/266](https\://github\.com/ansible\-collections/community\.openwrt/pull/266)\)\.

<a id="bugfixes-5"></a>
### Bugfixes

* uci \- compare the current value before setting a scalar or dict option\, so that <code>command\=set</code>\, <code>command\=ensure</code> and <code>command\=section</code> are idempotent \([https\://github\.com/ansible\-collections/community\.openwrt/issues/262](https\://github\.com/ansible\-collections/community\.openwrt/issues/262)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/263](https\://github\.com/ansible\-collections/community\.openwrt/pull/263)\)\.

<a id="v1-7-0"></a>
## v1\.7\.0

<a id="release-summary-6"></a>
### Release Summary

Regular release\. One new feature and two bugfixes\.

<a id="minor-changes-6"></a>
### Minor Changes

* opkg \- add <code>conf\_file</code> parameter to pass <code>\-\-conf</code> to opkg install and update invocations \([https\://github\.com/ansible\-collections/community\.openwrt/issues/239](https\://github\.com/ansible\-collections/community\.openwrt/issues/239)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/248](https\://github\.com/ansible\-collections/community\.openwrt/pull/248)\)\.

<a id="bugfixes-6"></a>
### Bugfixes

* init role \- do not suppress real module failures when checking for opkg/apk availability \([https\://github\.com/ansible\-collections/community\.openwrt/issues/250](https\://github\.com/ansible\-collections/community\.openwrt/issues/250)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/253](https\://github\.com/ansible\-collections/community\.openwrt/pull/253)\)\.
* template action plugin \- work around an ansible\-core change that made this action ignore <code>failed\_when</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/252](https\://github\.com/ansible\-collections/community\.openwrt/issues/252)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/254](https\://github\.com/ansible\-collections/community\.openwrt/pull/254)\)\.

<a id="v1-6-0"></a>
## v1\.6\.0

<a id="release-summary-7"></a>
### Release Summary

Regular release\.

<a id="minor-changes-7"></a>
### Minor Changes

* uci \- add <code>find\_all</code> to the Python module metadata command choices and return its matches in <code>result\_list</code> \([https\://github\.com/ansible\-collections/community\.openwrt/pull/242](https\://github\.com/ansible\-collections/community\.openwrt/pull/242)\)\.

<a id="v1-5-0"></a>
## v1\.5\.0

<a id="release-summary-8"></a>
### Release Summary

Regular release\.

<a id="minor-changes-8"></a>
### Minor Changes

* apk \- add option <code>allow\_untrusted</code> to be able to install local packages \([https\://github\.com/ansible\-collections/community\.openwrt/issues/195](https\://github\.com/ansible\-collections/community\.openwrt/issues/195)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/224](https\://github\.com/ansible\-collections/community\.openwrt/pull/224)\)

<a id="v1-4-0"></a>
## v1\.4\.0

<a id="release-summary-9"></a>
### Release Summary

Regular release\.

<a id="minor-changes-9"></a>
### Minor Changes

* copy action plugin \- declare <code>\_file</code> shell module utils dependency \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* file action plugin \- declare <code>\_file</code> shell module utils dependency \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* lineinfile action plugin \- declare <code>\_file</code> shell module utils dependency \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* openwrt\_action plugin utils \- add shell <code>module\_utils</code> support\, allowing action plugins to declare shell libraries that are transferred to the remote node and sourced before the module script runs \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* slurp action plugin \- declare <code>\_file</code> shell module utils dependency \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* stat action plugin \- declare <code>\_file</code> shell module utils dependency \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* uci action plugin \- declare <code>\_file</code> shell module utils dependency \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.
* wrapper \- refactor into a thin bootstrapper that sources each entry in <code>\_openwrt\_libs</code> before executing the module\; all shared framework code moved to <code>module\_utils/\_core\.sh</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/44](https\://github\.com/ansible\-collections/community\.openwrt/issues/44)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/233](https\://github\.com/ansible\-collections/community\.openwrt/pull/233)\)\.

<a id="v1-3-0"></a>
## v1\.3\.0

<a id="release-summary-10"></a>
### Release Summary

Regular and bugfix release\. This release include one braking change in the setup module\.

<a id="minor-changes-10"></a>
### Minor Changes

* init role \- improve error\-handling when no package manager is found \([https\://github\.com/ansible\-collections/community\.openwrt/issues/204](https\://github\.com/ansible\-collections/community\.openwrt/issues/204)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/207](https\://github\.com/ansible\-collections/community\.openwrt/pull/207)\)\.
* package\_facts \- move initialization code to <code>init\(\)</code> function \([https\://github\.com/ansible\-collections/community\.openwrt/pull/191](https\://github\.com/ansible\-collections/community\.openwrt/pull/191)\)\.
* uci \- move initialization code to <code>init\(\)</code> function \([https\://github\.com/ansible\-collections/community\.openwrt/pull/191](https\://github\.com/ansible\-collections/community\.openwrt/pull/191)\)\.

<a id="breaking-changes--porting-guide"></a>
### Breaking Changes / Porting Guide

* setup \- sensitive wireless credentials are now redacted from the <code>openwrt\_wireless</code> facts by default unless <code>expose\_secrets\=true</code> option is passed \([https\://github\.com/ansible\-collections/community\.openwrt/issues/38](https\://github\.com/ansible\-collections/community\.openwrt/issues/38)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/211](https\://github\.com/ansible\-collections/community\.openwrt/pull/211)\)\.

<a id="bugfixes-7"></a>
### Bugfixes

* copy \- fix vault\-encrypted source files being transferred to the remote without decryption \([https\://github\.com/ansible\-collections/community\.openwrt/issues/201](https\://github\.com/ansible\-collections/community\.openwrt/issues/201)\)\.
* copy \- implement diff mode\, which was declared as supported but never produced diff output \([https\://github\.com/ansible\-collections/community\.openwrt/issues/209](https\://github\.com/ansible\-collections/community\.openwrt/issues/209)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/219](https\://github\.com/ansible\-collections/community\.openwrt/pull/219)\)\.
* roles/common \- use <code>community\.openwrt\.wait\_for\_connection</code> in the <code>Wait for connection</code> handler to avoid the <code>python3 not found</code> failure \([https\://github\.com/ansible\-collections/community\.openwrt/issues/196](https\://github\.com/ansible\-collections/community\.openwrt/issues/196)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/218](https\://github\.com/ansible\-collections/community\.openwrt/pull/218)\)\.
* uci \- fix <code>command\=find</code> returning a generic \"Unknown error\.\" message and omitting <code>result</code> when no matching section is found \([https\://github\.com/ansible\-collections/community\.openwrt/issues/170](https\://github\.com/ansible\-collections/community\.openwrt/issues/170)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/210](https\://github\.com/ansible\-collections/community\.openwrt/pull/210)\)\.

<a id="v1-2-0"></a>
## v1\.2\.0

<a id="release-summary-11"></a>
### Release Summary

Regular and bugfix release\.

<a id="minor-changes-11"></a>
### Minor Changes

* copy action plugin \- remove redundant code \([https\://github\.com/ansible\-collections/community\.openwrt/pull/192](https\://github\.com/ansible\-collections/community\.openwrt/pull/192)\)\.
* openwrt\_action plugin utils \- remove redundant code \([https\://github\.com/ansible\-collections/community\.openwrt/pull/192](https\://github\.com/ansible\-collections/community\.openwrt/pull/192)\)\.

<a id="bugfixes-8"></a>
### Bugfixes

* copy \- fix destination file name if <code>dest</code> is a directory \([https\://github\.com/ansible\-collections/community\.openwrt/pull/165](https\://github\.com/ansible\-collections/community\.openwrt/pull/165)\)\.
* openwrt\_action plugin utils \- exception classes were not calling the parent\'s constructor correctly \([https\://github\.com/ansible\-collections/community\.openwrt/pull/161](https\://github\.com/ansible\-collections/community\.openwrt/pull/161)\)\.

<a id="new-modules-3"></a>
### New Modules

* community\.openwrt\.group \- Add or remove groups\.

<a id="v1-1-0"></a>
## v1\.1\.0

<a id="release-summary-12"></a>
### Release Summary

See [https\://github\.com/ansible\-collections/community\.openwrt/blob/main/CHANGELOG\.md](https\://github\.com/ansible\-collections/community\.openwrt/blob/main/CHANGELOG\.md) for all changes\.

<a id="minor-changes-12"></a>
### Minor Changes

* init role \- enable check mode in the task checking package manager compatibility \([https\://github\.com/ansible\-collections/community\.openwrt/pull/136](https\://github\.com/ansible\-collections/community\.openwrt/pull/136)\)\.
* nohup \- use <code>init\(\)</code> function to declare parameters \([https\://github\.com/ansible\-collections/community\.openwrt/pull/131](https\://github\.com/ansible\-collections/community\.openwrt/pull/131)\)\.
* setup \- collect <code>ansible\_date\_time</code> facts as well \([https\://github\.com/ansible\-collections/community\.openwrt/issues/52](https\://github\.com/ansible\-collections/community\.openwrt/issues/52)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/138](https\://github\.com/ansible\-collections/community\.openwrt/pull/138)\)\.
* setup \- report <code>ansible\_pkg\_mgr</code> fact with the detected package manager used \([https\://github\.com/ansible\-collections/community\.openwrt/pull/136](https\://github\.com/ansible\-collections/community\.openwrt/pull/136)\)\.

<a id="bugfixes-9"></a>
### Bugfixes

* ping \- module code must indicate it does not support check mode \([https\://github\.com/ansible\-collections/community\.openwrt/pull/132](https\://github\.com/ansible\-collections/community\.openwrt/pull/132)\)\.
* setup \- generate an empty factoid when the underlying command <code>ubus call</code> returns empty \([https\://github\.com/ansible\-collections/community\.openwrt/issues/149](https\://github\.com/ansible\-collections/community\.openwrt/issues/149)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/151](https\://github\.com/ansible\-collections/community\.openwrt/pull/151)\)\.

<a id="new-modules-4"></a>
### New Modules

* community\.openwrt\.package\_facts \- Gather package facts in OpenWrt systems\.
* community\.openwrt\.tempfile \- Creates temporary files and directories on OpenWrt nodes\.

<a id="v1-0-0"></a>
## v1\.0\.0

<a id="release-summary-13"></a>
### Release Summary

First GA release of the community\.openwrt collection\.

<a id="v0-4-0"></a>
## v0\.4\.0

<a id="release-summary-14"></a>
### Release Summary

Establish mechanism for integration testing\.
Add support to the <code>apk</code> package manager\.
Modules now have lifecycle functions <code>init\(\)</code> and <code>validate\(\)</code>\.

<a id="minor-changes-13"></a>
### Minor Changes

* command \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* copy \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* file \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* lineinfile \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* opkg \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* service \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* slurp \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* stat \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* sysctl \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* uci \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.
* wrapper \- use functions <code>init\(\)</code> and <code>validate\(\)</code> \([https\://github\.com/ansible\-collections/community\.openwrt/issues/47](https\://github\.com/ansible\-collections/community\.openwrt/issues/47)\, [https\://github\.com/ansible\-collections/community\.openwrt/pull/67](https\://github\.com/ansible\-collections/community\.openwrt/pull/67)\)\.

<a id="new-modules-5"></a>
### New Modules

* community\.openwrt\.apk \- Manage packages with apk on OpenWrt\.

<a id="v0-3-0"></a>
## v0\.3\.0

<a id="release-summary-15"></a>
### Release Summary

Add <code>\.devcontainer</code> setup\.
Create User and Module Dev Guides\.
Generate collection docs in GitHub\.
Simplify collection\-level molecule tests\.
Rename setup role to <code>community\.openwrt\.init</code>\.

<a id="v0-2-0"></a>
## v0\.2\.0

<a id="release-summary-16"></a>
### Release Summary

Use action plugins to \"wrap\" shell\-based modules\.
Update <code>build\_ignore</code> in <code>galaxy\.yml</code>\.
Move module docs to <code>\.py</code> files\.
Mark <code>shell\=ash</code> for <code>shellcheck</code>\.

<a id="minor-changes-14"></a>
### Minor Changes

* command \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* command action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* copy \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* copy action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* file \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* file action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* lineinfile \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* lineinfile action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* nohup \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* nohup action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* openwrt\_action plugin utils \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* opkg \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* opkg action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* ping \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* ping action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* service \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* service action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* setup \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* setup action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* slurp \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* slurp action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* stat \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* stat action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* sysctl \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* sysctl action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* uci \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* uci action plugin \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.
* wrapper \- revamp the shell wrapping mechanism \([https\://github\.com/ansible\-collections/community\.openwrt/pull/14](https\://github\.com/ansible\-collections/community\.openwrt/pull/14)\)\.

<a id="v0-1-0"></a>
## v0\.1\.0

<a id="release-summary-17"></a>
### Release Summary

This is the first release of the <code>community\.openwrt</code> collection\.
The code in this collection was mostly brought over from gekmihesg\.openwrt \(Ansible role\)\.
