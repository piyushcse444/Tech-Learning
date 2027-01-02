# Seven-day Linux security and troubleshooting lab sprint

Date proposed: 2026-12-22 | Skill IDs: L01–L05, introductory S01/O01, N02 preview | Status: PLANNED

## Goal
Build, operate, secure and diagnose one fictional Linux application server. This is a focused practical extension of Weeks 1–2, not a claim of Linux mastery or a change to the full roadmap. Current baseline: L01 revision required; L02–L05 unassessed. Resume the sticky-bit question and pending filesystem lab before progressing. No learner-executed evidence has been recorded for this sprint.

## Lab environment
Use an isolated Ubuntu Server VM (suggestion: 2 vCPUs, 4 GB RAM, 30 GB virtual disk) with console access, private host-only network for lab access, and NAT only as needed for package downloads. Snapshot before changes. Do not expose services to the Internet, modify an existing service host, use employer systems, or commit secrets, real logs/configs, keys, or private network details. Use a fictional service with dummy data; a small HTTP service is sufficient. Use sudo only for scoped administration and keep a recovery console available. The tutor provides hints, not full solutions initially.

Budget: ~20 structured hours including recall, teach-back and documentation. Follow the existing learning regimen: predict -> attempt -> collect evidence -> simulate one safe fault -> recover -> explain independently. If a day fails, repeat or defer stretch work instead of claiming completion.

| Day | Time | Skill focus | Lab deliverable |
|---|---:|---|---|
| 1 | 2.5 h | L01 filesystem and links | Evidence for inode, hard/symbolic link, traversal and open-file questions |
| 2 | 2.5 h | L01 access control | Least-privilege user/group and application directory matrix |
| 3 | 2.5 h | L02 processes, systemd, logs | Working non-root managed service and recovery from safe startup failure |
| 4 | 2.5 h | L03 shell and automation | Read-only health/audit script with meaningful exit status |
| 5 | 2.5 h | L04 storage, resources and packages | Resource-diagnostic report and tested backup/restore |
| 6 | 4 h | L05 SSH, ports, hardening; S01 preview | Private authenticated access, minimal firewall exposure, log and policy checks |
| 7 | 3.5 h | Integrated checkpoint | Independent deployment/hardening, troubleshooting and evidence review |

## Day 1 — filesystem recovery and revision
- Read the existing note and answer pending questions on symlinks, directory traversal, sticky bit, deleted-open files and inode exhaustion before looking at the solution.
- In a fresh temporary directory, create a file, hard link and symlink. Predict inode/link-count and content after overwrite, unlink and recreate; compare actual outputs.
- Demonstrate a small deleted-but-open file with a descriptor; compare observations from df, du and lsof (optional; do not fill the disk).
- Test directory read vs execute on dummy data as a non-root user.
- Command hints: ls -li, stat, ln, readlink, df -h, df -i, du, lsof, namei.
- Pass: explain why symlink and hard link differ, why parent permissions matter, and why removing a pathname may not free storage. Recover by restoring permissions and closing the scratch descriptor.

## Day 2 — identities, least privilege and permissions
- Create synthetic identities: deployer, appsvc and reviewer; separate groups. Build /opt/labapp, /etc/labapp, /var/lib/labapp and /var/log/labapp on the VM.
- Design owner/group/mode matrix: only deployer/administrator manages binaries/config; appsvc can read required files and write designated state/logs; reviewer has narrowly scoped read access; unrelated user is denied.
- Test ordinary modes, umask, sticky bit in scratch shared directory, setgid group inheritance and ACLs (if available). Explain SUID risks using inspection only; do not create a privileged executable.
- Command hints: id, getent, useradd, groupadd, usermod, chown, chmod, umask, getfacl, setfacl, sudo -u.
- Fault: intentionally misconfigure one lab directory, prove denied or excessive access, correct it and retest each role.
- Pass: prove allowed and denied operations as each identity, without chmod 777 or unnecessary root.

## Day 3 — processes, managed services and logs
- Run a small HTTP service with synthetic content on loopback using a non-root service identity; inspect PID/PPID, sockets, resources and descriptors.
- Make it a systemd service with correct working directory, explicit runtime identity and safe restart behavior. Compare running process versus enabled service.
- Observe journal output; stop/start/restart and inspect the exact service.
- Fault: introduce a wrong working directory or an invalid non-sensitive configuration value, diagnose using service status/journal, restore and retest.
- Command hints: ps, pstree, top, kill, ss, systemctl, journalctl, curl, /proc.
- Pass: show service identity, a successful request, failure evidence and a verified recovery. No unrelated process termination.

## Day 4 — shell automation
- Practice pipes, redirection, stdout/stderr, quoting, variables, exit status, conditions and functions using only synthetic logs.
- Write a small Bash health-check script: report service status, expected listen endpoint, disk/inode usage and recent error count; use clear output, return nonzero on a failed essential check, and make no repairs automatically.
- Command hints: grep, awk, sort, uniq, cut, find, test, bash -n, journalctl.
- Fault: stop only the lab service, run script, validate failure status, restart and rerun.
- Pass: independently explain pipeline and redirection, quote variables, distinguish no matches from errors, test success/failure cases. Save sanitised script, not live system output.

## Day 5 — packages, storage, resource diagnosis and recovery
- Inspect installed packages and learn trusted package-repository/update concepts (APT hands-on; compare RPM/DNF conceptually). Inspect filesystem/mount and process resource usage; distinguish memory/cache and disk/inodes.
- Create a small synthetic backup of lab configuration/state; restore to a new scratch location and compare checksums.
- Simulate a missing lab config or use bounded scratch files to compare disk usage; never deliberately exhaust real VM RAM, filesystem or inodes.
- Command hints: apt, dpkg, df, du, lsblk, findmnt, free, vmstat, tar, sha256sum.
- Pass: identify which measure tells you capacity versus reachable data, prove restored content matches the original, and explain how to distinguish disk, inode and memory symptoms.

## Day 6 — SSH, network visibility and hardening
- Create and use an SSH key for the disposable VM, inspect ownership/modes of SSH files and test another login while retaining console access. Review effective SSH configuration, validate changes before reload; disable password login only after tested key login and a recoverable console. No public exposure.
- Compare loopback bind vs the private lab interface. If exposing the test application to the private client, restrict the VM firewall to the required lab source and port; verify both permitted and denied access from authorized lab endpoints. Retain SSH access and a rollback path.
- Inspect authentication/service events, list unexpected listening services, check update status, and inspect AppArmor status. Discuss SELinux and auditd at introductory level; if time permits, audit changes to one synthetic sensitive file.
- Command hints: ssh, ssh-keygen, sshd -t, sshd -T, ip, ss, curl, ufw, journalctl, aa-status, auditctl.
- Fault: a scoped app firewall/bind mismatch or an incorrect dummy key-file permission (not an administrator account); diagnose and recover.
- Pass: demonstrate key-based login, intended private access, evidence of prevented unauthorized access, and a concise before/after security checklist. Keep private keys and real addresses out of the repo.

## Day 7 — independent integrated assessment
Using a snapshot or fresh lab instance, independently reproduce the application layout, dedicated identity, service, intended private access, log checks, backup and health script. The tutor sets three safe faults without giving their fixes: excessive/restricted file permission, service startup configuration, and app bind/firewall mismatch. Explain hypotheses, gather evidence, repair only the cause and repeat the original health/negative access tests. Give a two-minute English incident teach-back.

Assessment: each relevant skill requires (1) accurate explanation, (2) independent practical evidence including a negative test when relevant, (3) safe failure recovery, and (4) subsequent delayed recall per PROGRESS.md before V. No status automatically advances after this plan. If needed, use a second Linux practice week rather than skipping weaknesses.

## Evidence and daily documentation
Record environment version, skill ID, time, predicted result, commands tried, sanitised observations, diagnosis, fix, retest, takeaway, and follow-up question. Save actual notes/labs/scripts into the existing Linux folders and update PROGRESS.md and the learning log only for demonstrated learning. Use new dated learning branches and manual PR review. Remove temporary files/users/services/rules or restore the clean snapshot after assessment. No solutions or fabricated outputs are included here.

## Immediate next step
Answer the pending sticky-bit question and predict the hard/symlink outcomes; then run Day 1 on a disposable VM and submit sanitised outputs. Continue to networking fundamentals after the Linux checkpoint; do not force advanced hardening, SELinux or auditd mastery into one week.
