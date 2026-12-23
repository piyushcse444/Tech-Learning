# linux-lab — disposable synthetic Ubuntu server (Docker edition)

Status: ACTIVE — baseline verified 2026-12-23 by Hermes (setup validation only).
Purpose: isolated, reusable platform for the seven-day Linux security sprint (PR #3 plan).
Challenge 01 = sprint Day 1 (L01 filesystem revision).

## Platform note (Hermes decision, 2026-12-23)
The sprint proposed an Ubuntu Server VM. This Windows host has no VM tooling
(no VirtualBox/Vagrant/QEMU; WSL has no distro installed), so the lab runs as a
Docker container on Docker Desktop (WSL2 engine, Docker 29.9.2). The container
gives a real isolated Ubuntu 24.04 userland: real users, groups, modes, inodes,
hard/symbolic links. Trade-offs vs a full VM: no systemd, no reboot, `lsof`
visibility is container-scoped, `/srv` is NOT a separate mount (use
`df -h /srv/appsync`, not `df /srv`). A WSL-Ubuntu or VirtualBox VM can be added
later if a scenario needs kernel/systemd features. Does not touch the ai-desktop
services or any host configuration beyond starting Docker Desktop.

## Connect
- Prerequisite: Docker Desktop running (it auto-starts with the container policy).
- Easiest: double-click `open-lab-shell.bat` (starts the container if needed, then opens bash).
- Or from any terminal: `docker exec -it linux-lab bash`
- The container console identity is root (like a VM console). Switch to a lab
  identity inside the container: `su - appsvc`, `su - deploy`, `su - reviewer`.
- Synthetic lab-only password for all three identities: `labpass` (not a secret).

## Identities (synthetic)
| User | UID | Groups | Scenario role |
|---|---|---|---|
| appsvc | 1001 | appsync | service account that runs labapp |
| deploy | 1002 | deploy | deployer who manages handoff files |
| reviewer | 1003 | reviewer | audit identity, narrow read needs |

## Layout
- `/opt/labapp`, `/etc/labapp`, `/var/lib/labapp`, `/var/log/labapp` — fictional
  labapp skeleton (set dressing for sprint Day 2; not part of challenge 01).
- `/srv/appsync` — challenge 01 handoff directory (planted state documented in
  `answers-challenge-01.md`; interpretation is part of the exercise).

## Installed tooling
coreutils, procps (ps, pkill), lsof, bsdutils (namei), acl (getfacl/setfacl),
file, python3, curl, sudo. No systemd.

## Lifecycle
- Fresh baseline (rollback): `./reset.sh` — recreates the container from
  `linux-lab:base`, discarding learner changes, restoring the planted baseline.
- Full rebuild from source: `docker build -t linux-lab:base .` then `./reset.sh`.
- Checkpoint of current state: `./snapshot.sh [tag]` (docker commit equivalent
  of a VM snapshot).
- Container name: `linux-lab`; restart policy `unless-stopped`.

## Baseline validation evidence (2026-12-23, Hermes-executed)
- Container boots; identities exist; `su - appsvc` path works.
- As `appsvc` in `/srv/appsync`: names list fine; `ls -l` shows `?????????`
  for every entry; `cat` of any file by name returns `Permission denied`.
- Root view inode evidence: `config.bak` inode 12607 links=1 (v1 content);
  `latest-config.txt` inode 12609 links=1 (v2 content); `current` is a symlink
  resolving by pathname to `latest-config.txt`; `application.yml` 640
  root:appsync; `/srv/appsync` directory mode 744 root:root.
- No exercise commands were executed on the learner's behalf; only setup
  validation that the environment boots and the scenario symptoms reproduce.