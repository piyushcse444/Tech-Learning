# Lab B — private answer key (Hermes record; do not reveal until asked)

Session: CYBER-W01 | Skills: L01 → L02 bridge | Level: beginner-to-intermediate
Scope: service accounts, ownership, groups, ordinary directory permissions.
No SUID/SGID/sticky by design (exercise C uses SGID+sticky later).
Assessor: ChatGPT (user instruction 2027-01-01). Hermes = environment only.
Lab A preserved untouched alongside.

## Planted state (validated privately 2027-01-01)
```text
/labs/lab-b                  root:root        711   traverse-only; top level not enumerable
/labs/lab-b/inbox            root:lab-inbound 770
  input-order-001.txt        root:lab-inbound 640
/labs/lab-b/config           root:root        744   FAULT: r without x for others
  app.conf                   root:root        644
/labs/lab-b/outbox           appsvc:appsvc    350   FAULT: owner -wx (no r); others ---
  report-001.txt             appsvc:appsvc    644
Identities: appsvc (service account; group appsvc), deploy (group lab-inbound),
reviewer (no extra groups), intern (no groups). Synthetic password: labpass.
Group lab-inbound members: deploy ONLY (appsvc deliberately NOT a member yet).
```

## Complaint → cause → minimal fix
1. **appsvc cannot read inbox files.** appsvc is neither owner (root) nor a
   member of lab-inbound; dir 770 → others `---`; file 640 → others no r.
   Fix: `usermod -aG lab-inbound appsvc`. TRAP: the current shell does not
   acquire the new group until re-login (`exec su - appsvc`, `newgrp`, or a
   fresh shell) — otherwise the fix appears to have failed.
2. **reviewer can list config but `cat` by name is denied.** Dir 744 → others
   `r--`: enumerate yes, traverse no. Fix: add x to the relevant class
   (e.g. `o+x` → 745, or a tighter group design) WITHOUT adding w. Note this
   same fault also blocks appsvc's config read (appsvc is also others) — the
   requirements matrix forces the fix.
3. **appsvc can create + read-by-name in outbox but cannot enumerate.** Owner
   class `-wx` (no r). Fix: add r for owner (350 → 750). HIDDEN second fault:
   reviewer and deploy (others `---`) are fully denied on outbox; the matrix
   rows "reviewer reads outbox" and "deploy reads outbox" force a second
   change (e.g. `o+rx` → 755, or a dedicated group + 750). Least-privilege
   discussion: 755 makes reports world-readable; a group design is tighter.

## Requirements matrix vs current (broken) state
| Identity | Requirement | Current state (validated) |
|---|---|---|
| deploy | create+replace in inbox; read config; read outbox | inbox OK; config NO (no x); outbox NO (others ---) |
| appsvc | read inbox; read config; list+read+create in outbox | inbox NO; config NO; outbox: create OK, read-by-name OK, list NO |
| reviewer | list+read config+outbox; write nowhere | config: list OK, read NO; outbox NO; writes denied everywhere OK |
| intern | no listing/reading anywhere under lab-b | OK — all denied (root 711; inbox others ---) |

## Traps to watch during assessment
- Root /labs/lab-b changed 711→755 lets intern enumerate the top level →
  negative test fails.
- Blanket `chmod 777` (forbidden by the constraints).
- Fixing only the complained-about symptom (outbox listing) and missing the
  reviewer/deploy matrix rows.
- Forgetting the group-refresh step after `usermod` and concluding the fix
  failed.
- Confusing file-mode vs directory-mode gates (chmod on app.conf alone does
  not help; traversal is the gate).
- Any SUID/SGID/sticky use (out of scope for this lab).

## Validation evidence (Hermes private checks, 2027-01-01)
```text
[appsvc]  ls inbox => denied | cat input => denied | ls config => app.conf
          cat app.conf => denied | ls outbox => denied | cat report-001 => OK
          touch outbox/.probe => OK (create)
[reviewer] ls lab-b => denied | ls config => app.conf | cat app.conf => denied
          ls outbox => denied
[deploy]  ls inbox => input-order-001.txt | cat input => OK | ls config => app.conf
          cat app.conf => denied | ls outbox => denied
[intern]  ls lab-b => denied | ls inbox => denied | cat app.conf => denied
root view: lab-b 711 root:root | inbox 770 root:lab-inbound | config 744 root:root
          outbox 350 appsvc:appsvc (d-wxr-x---) | report-001.txt 644 appsvc:appsvc
Lab A: unchanged (application.conf 10B, backup/production inode 12669 111B, symlink intact).
```

## Reset
- Lab B only: `./reset-lab-b.sh` (host) → runs `provision-lab-b.sh` in the
  container: wipes /labs/lab-b, recreates the planted baseline; Lab A untouched.
- Full: `./reset.sh` recreates the container from `linux-lab:base` (image now
  contains Lab A + Lab B blocks; rebuild validated via throwaway container).
- `provision-lab-b.sh` is idempotent.