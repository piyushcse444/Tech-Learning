# Linux — L01 to L05
Goal: independent administration and troubleshooting at intermediate level, not command memorisation.
## Sequence
- L01: filesystem hierarchy, files/inodes, paths, permissions, users/groups, ownership, links.
- L02: processes, signals, parent/child, jobs, systemd, journald, resource usage.
- L03: shell quoting, pipes, redirection, exit codes, variables, loops, functions, safe scripts.
- L04: packages, disk usage, mounts, storage basics, memory, CPU, I/O.
- L05: SSH/key concepts, environment, socket/port diagnostics and service troubleshooting.
Start with [Day 1](notes/week1-day1-filesystem-permissions.md) and [Day 2](notes/week1-day2-identity-and-permissions.md). [Lab B evidence](labs/revision-to-day3.md#lab-b-evidence) · Next practical check is C. Use a personal Linux VM or WSL where appropriate; systemd features depend on the environment. Do not test against work systems from this repo.

## Defensive cybersecurity outcome
Apply least privilege, dedicated service identities, secure file ownership and ACLs, SSH hardening, service/log investigation, package patch awareness, backup/restore and audit evidence. Practice safe failure/recovery in an isolated VM. The proposed Week 1 seven-day security sprint is tracked in PR #3 until merged.
