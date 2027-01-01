#!/bin/bash
# Provisions Lab B — the handoff share (ownership, groups, ordinary directory
# permissions; service accounts). Idempotent: wipes and recreates /labs/lab-b.
# Ensures the identities and the lab-inbound group exist.
# Private key: answers-lab-b.md. No SUID/SGID/sticky bits by design (later).
set -euo pipefail

# --- identities (synthetic passwords: labpass) ---
id intern >/dev/null 2>&1 || useradd -m -s /bin/bash intern
for u in appsvc deploy reviewer intern; do
  echo "${u}:labpass" | chpasswd
done
getent group lab-inbound >/dev/null 2>&1 || groupadd lab-inbound
id -nG deploy | grep -qw lab-inbound || usermod -aG lab-inbound deploy

# --- planted tree ---
rm -rf /labs/lab-b
mkdir -p /labs/lab-b/inbox /labs/lab-b/config /labs/lab-b/outbox

printf 'order=001\nitem=synthetic-widget\nqty=10\n' > /labs/lab-b/inbox/input-order-001.txt
printf 'service=labapp\nshare=/labs/lab-b\nsynthetic=true\n' > /labs/lab-b/config/app.conf
printf 'report=001\nstatus=processed\nsynthetic=true\n' > /labs/lab-b/outbox/report-001.txt

chown root:root         /labs/lab-b /labs/lab-b/config
chown root:lab-inbound  /labs/lab-b/inbox /labs/lab-b/inbox/input-order-001.txt
chown appsvc:appsvc     /labs/lab-b/outbox /labs/lab-b/outbox/report-001.txt

chmod 711 /labs/lab-b
chmod 770 /labs/lab-b/inbox
chmod 640 /labs/lab-b/inbox/input-order-001.txt
chmod 744 /labs/lab-b/config
chmod 644 /labs/lab-b/config/app.conf
chmod 350 /labs/lab-b/outbox
chmod 644 /labs/lab-b/outbox/report-001.txt