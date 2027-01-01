#!/bin/bash
# Provisions the linux-lab base image (the "fresh snapshot").
# Creates synthetic identities, a fictional app layout, and the challenge-01
# scenario tree. Re-running this script inside a fresh container recreates
# the exact baseline. See answers-challenge-01.md for the planted-fault key.
set -euo pipefail

# --- Synthetic identities (lab-only password for all: labpass) ---
for u in appsvc deploy reviewer; do
  id "$u" >/dev/null 2>&1 || useradd -m -s /bin/bash "$u"
  echo "${u}:labpass" | chpasswd
done
getent group appsync >/dev/null 2>&1 || groupadd appsync
usermod -aG appsync appsvc

# --- Fictional application layout (sprint Day 2 set dressing) ---
mkdir -p /opt/labapp /etc/labapp /var/lib/labapp /var/log/labapp
printf 'labapp=1.0.0-synthetic\n' > /opt/labapp/version.txt
printf 'server:\n  bind: 127.0.0.1\n  port: 8080\n' > /etc/labapp/application.yml
chmod 644 /opt/labapp/version.txt /etc/labapp/application.yml

# --- Challenge 01: the /srv/appsync handoff directory ---
mkdir -p /srv/appsync

# v1 content, a hard link to the same inode, and a symlink by pathname:
printf 'release=2026-12-01\nconfig-revision=v1\nnote=pre-cleanup snapshot\n' > /srv/appsync/latest-config.txt
ln    /srv/appsync/latest-config.txt /srv/appsync/config.bak
ln -s /srv/appsync/latest-config.txt /srv/appsync/current

# The "nightly cleanup job" removes the pathname; the deployer later
# recreates it with new content (this allocates a different inode):
rm /srv/appsync/latest-config.txt
printf 'release=2026-12-23\nconfig-revision=v2\nnote=post-cleanup snapshot\n' > /srv/appsync/latest-config.txt

# App config the service actually reads (group-readable for appsync):
printf 'app:\n  name: labapp\n  config: /srv/appsync/current\n' > /srv/appsync/application.yml
chown root:appsync /srv/appsync/application.yml
chmod 640 /srv/appsync/application.yml

# Ownership: config handoff files belong to the deployer identity:
chown root:deploy /srv/appsync/latest-config.txt /srv/appsync/config.bak
chown root:root   /srv/appsync

# Baseline modes (deliberate; interpretation is part of the exercise):
chmod 644 /srv/appsync/latest-config.txt /srv/appsync/config.bak

chmod 744 /srv/appsync

# --- Lab A: file identity exercise (/labs/lab-a) ---
# Fixed mapping (randomly chosen 2026-12-23; private key: answers-lab-a.md):
#   recovery.conf -> application.conf   (symbolic link)
#   backup.conf <-> production.conf     (hard link, shared inode)
#   application.conf                    (independent file; symlink target)
# All four names carry identical synthetic content on purpose.
mkdir -p /labs/lab-a
LABA_CONF='# synthetic config - lab-a\nservice=labapp\nmode=standby\nsynthetic=true\ngenerated=2026-12-23\n'
printf "$LABA_CONF" > /labs/lab-a/backup.conf
printf "$LABA_CONF" > /labs/lab-a/application.conf
ln /labs/lab-a/backup.conf /labs/lab-a/production.conf
ln -s /labs/lab-a/application.conf /labs/lab-a/recovery.conf
chown -R appsvc:appsvc /labs
chmod 755 /labs /labs/lab-a
chmod 644 /labs/lab-a/backup.conf /labs/lab-a/application.conf /labs/lab-a/production.conf

# --- Lab B: handoff share (ownership/groups/directory permissions) ---
# Delegated to provision-lab-b.sh (idempotent; private key: answers-lab-b.md).
/usr/local/sbin/provision-lab-b.sh