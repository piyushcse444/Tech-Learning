# Challenge 01 — answer key (Hermes record; do not reveal to the learner until asked)

Session: CYBER-W01-2026-12-23 | Skill: L01 (revision) | Sprint Day 1 (PR #3 plan)

## Planted state (the faults and the scenario mechanics)
1. `/srv/appsync` is mode **744 root:root**. Group and others have `r` but no
   `x`. `appsvc` matches the *others* class → can enumerate names (getdents
   needs r) but cannot traverse (open/stat need x on the parent). Hence:
   `ls` shows names, `ls -l` shows `?????????` per entry (stat denied), and
   `cat <name>` fails with Permission denied **regardless of the file's own
   mode**. The file modes are largely irrelevant to this symptom.
2. Hard-link/symlink lifecycle: `latest-config.txt` was created with v1 content
   (inode A), hard-linked to `config.bak` (link count 2), and symlinked as
   `current` (pathname). The "cleanup job" ran `rm latest-config.txt` →
   pathname removed, inode A link count drops to 1 (still alive via
   config.bak). The deployer then recreated `latest-config.txt` with v2 content
   → **new inode B**. Result: `config.bak` = old inode (v1); `current` resolves
   by pathname to inode B (v2). This is the intended v1/v2 divergence.
3. `application.yml` is 640 root:appsync and `appsvc` is in group `appsync` →
   once traversal works, appsvc reads it via group `r`. No file-mode change
   should be needed for the app's own config.
4. The "space leak" claim is **unfounded in this baseline**: the v1 data blocks
   are legitimately still referenced by `config.bak` (a hard link is not an
   orphan). No process holds a deleted-open file; `lsof +L1` should show
   nothing relevant. Space freed by the rm is freed; what remains is normal
   hard-link accounting. (df caveat in this container: `/srv` is not a mount,
   so target `/srv/appsync`.)

## Expected diagnosis path
- Complaint 1: directory `r` vs `x`. `namei -l /srv/appsync/application.yml`
  shows where traversal is denied; `ls -l` vs `ls` difference is explained by
  getdents (r) vs stat/open (x).
- Complaint 2: hard links name an **inode**; symlinks name a **pathname**.
  Evidence: `ls -li`, `stat` (inode numbers, link counts), `readlink current`.
- Complaint 3: `df -h /srv/appsync`, `du -sh /srv/appsync`, `lsof +L1` →
  conclude no orphaned deleted file; explain why config.bak still occupies
  blocks.

## Acceptable fixes for complaint 1 (assess reasoning, not just outcome)
- Minimal and defensible: `chmod g+x /srv/appsync` (appsvc is in appsync;
  preserves least privilege) or `chmod o+x /srv/appsync`. Ask the learner
  which and why, and what the other class then still cannot do.
- Also workable: `chown appsvc /srv/appsync` (owner gains x) — but then probe
  the deployer's workflow: `deploy` (others class) may lose the ability to
  create/replace files there. The enterprise-correct end state probably keeps
  the deployer able to write (e.g., directory root:appsync 755 + add deploy to
  appsync, or another matrix the learner justifies). Second-order effects are
  part of the assessment.
- Over-grant to challenge: `chmod 777` on the directory "to make it work" →
  reject and discuss what 777 actually allows (any user can create/unlink).
- Wrong direction to reject: changing `application.yml` mode (644→666 etc.) —
  the barrier is traversal, not the file mode.

## Pass criteria (all required for L01 evidence)
1. Explains directory r vs x and why `ls -l` prints `?????????` while plain
   `ls` prints names.
2. Explains the v1/v2 divergence via inode identity (hard link) vs pathname
   (symlink), backed by `ls -li`/`stat`/`readlink` evidence the learner ran.
3. Correctly evaluates the "space leak" claim with df/du/lsof evidence and
   explains why config.bak's blocks are not orphaned.
4. Applies a minimal fix, verifies as `appsvc` that read-by-name works, checks
   the deployer's write path afterwards, and justifies the choice. No 777.
5. Teach-back in the learner's own words (English), per the learning regimen.

## Rollback
`./reset.sh` restores this exact planted state.