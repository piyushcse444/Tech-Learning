# Lab A — File Identity: private answer key (Hermes record; do not reveal until asked)

Session: CYBER-W01-2026-12-23 | Skill: L01 | Level 1 (one concept: file identity)
Environment: linux-lab container, /labs/lab-a, learner account `appsvc`.

## Planted mapping (randomly chosen 2026-12-23)
- `recovery.conf` — **symbolic link** → `/labs/lab-a/application.conf` (own inode 12681, stored path)
- `backup.conf` + `production.conf` — **hard-link pair** (shared inode 12669, links=2)
- `application.conf` — **independent regular file** (inode 12679, links=1); ALSO the symlink target
- All four names: identical synthetic content (md5 c24ae16bb4800323f725426320f9cdef),
  owner appsvc:appsvc, mode 644; directory /labs/lab-a mode 755 appsvc.
- Content is deliberately identical everywhere: content alone cannot distinguish the
  three mechanisms; only inode/link structure can.

## Validation evidence (2026-12-23, Hermes private checks — setup validation only)
```text
12679 -rw-r--r-- 1 appsvc appsvc   91 application.conf   (independent, links=1)
12669 -rw-r--r-- 2 appsvc appsvc   91 backup.conf        (hard pair, links=2)
12669 -rw-r--r-- 2 appsvc appsvc   91 production.conf    (hard pair, links=2)
12681 lrwxrwxrwx 1 appsvc appsvc   28 recovery.conf -> /labs/lab-a/application.conf
readlink recovery.conf = /labs/lab-a/application.conf
md5sum: identical for all four names.
appsvc checks (no residue): all four readable; dir writable; regular file writable; id=appsvc.
```

## Expected findings (for assessment — not for revealing)
- Hard-link pair: same inode number, link count 2; either name opens the same file.
  Writing via one name changes what the other name sees (content already identical,
  so the discriminator is the inode identity, not the bytes).
- Symlink: `ls -l` shows `lrwxrwxrwx` and `->`; own inode; stores a PATH; if the
  target were removed it would dangle. Its mode column is not a permission issue.
- Independent file: links=1, own inode; identical content to the others.
- Common traps to watch for: assuming identical content ⇒ identical mechanism;
  treating the symlink's `rwx` mode as the interesting permission; concluding a
  mechanism from file size alone.

## Reset / reproducibility
- `provision.sh` now contains a FIXED Lab A block (same mapping), and the image
  `linux-lab:base` was rebuilt on 2026-12-23 — `./reset.sh` restores this exact lab.
- To re-randomize later: pick a new mapping, recreate /labs/lab-a, update this key.