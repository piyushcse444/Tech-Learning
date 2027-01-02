# 🐧 Linux Days 1–2 • 20-minute refresher

**L01 · 30 Dec 2026** · [Practice plan](../labs/revision-to-day3.md) · [Full Day 1 notes](../notes/week1-day1-filesystem-permissions.md)

Start with the pictures. Cover the tables and explain what each arrow means. All names, modes and inode numbers below are examples.

## 1 · Follow the name (5 min)

A directory stores names. An inode holds metadata such as ownership, mode and size, plus information about the stored data. Compare inode numbers within the same filesystem.

```text
BEFORE                       AFTER unlink + recreate app.yml
app.yml ─┐                   app.yml ────► #88  v2
         ├──► #42  v1
copy.yml ┘                   copy.yml ───► #42  v1

live.yml → "app.yml"         live.yml → "app.yml" → #88
```

- **Hard link** — here, copy.yml is a second name for #42. An in-place edit affects both names. Replacing app.yml leaves copy.yml attached to #42.
- **Symbolic link** — live.yml has its own inode containing a path. Between deletion and recreation the link dangles. A relative target starts in the symlink’s directory.
- **Open file** — a process can keep using its open file descriptor after the last name disappears. Storage can remain allocated even with zero hard links. The whole file needn't be in RAM.

| Symptom | Evidence to compare |
|---|---|
| Two names show identical content | Filesystem + inode + link count. Matching content alone proves little. |
| Deleted log, disk still busy | Compare filesystem allocation (`df -h .`) with reachable files (`du -sh .`). Check remaining links and open references before concluding why. |
| Free bytes, new files fail | Check inode availability (`df -i .`) on the same filesystem. Quotas and other limits can also matter. |

## 2 · Read the path (5 min)

```text
/etc/demo/app.yml
  ↑    ↑     ↑
  x    x     r     to read a known file
```

Every parent, including /, needs search permission. Assume ordinary permissions and an unprivileged process.

| Bit | File | Directory |
|---|---|---|
| r = 4 | Read bytes | List names |
| w = 2 | Change bytes | Change entries, usually with x |
| x = 1 | Execute a program | Look up a known name or enter |

**r without x** → names may appear while a detailed listing lacks metadata.  
**x without r** → a known path may work even though listing fails.  
**w + x on the parent** → an entry may be removed even if the file is read-only. Sticky rules, ACLs, immutable flags and read-only mounts can change the result.

## 3 · Whose permissions apply? (5 min)

A service account is the Linux identity a process runs under. For example, a deployer maintains a Spring Boot JAR and a runtime account reads it. Running Java does not give the process the deployer's permissions.

```text
-rw-r-----  1  deploy  appgroup  128  app.yml
 6  4  0        owner   group
```

```mermaid
flowchart TD
  A{"Process UID matches owner?"} -->|Yes| B["Owner · rw-"]
  A -->|No| C{"File GID matches a process group?"}
  C -->|Yes| D["Group · r--"]
  C -->|No| E["Others · ---"]
```

UID identifies a user. GID identifies a group. Check the process's effective identity and supplementary groups. Under ordinary mode bits, one matching class applies. An owner cannot borrow more generous group bits. Existing processes may keep old group memberships after a change.

| Need | Recall |
|---|---|
| Inspect current identity | `id` |
| Inspect the directory itself | `ls -ld` |
| Inspect metadata | `stat` |
| Change mode / owner / group | `chmod` / `chown` / `chgrp`, subject to permission |
| Run a permitted command as another identity | `sudo` checks policy. A service account need not have sudo access. |

## 4 · Creation and special permissions (5 min)

**umask removes bits requested at creation.** Without a default ACL, use requested mode AND the inverse of the mask. Existing files stay unchanged.

| Requested | Mask | Result |
|---|---|---|
| File 666 | 027 | 640 · rw-r----- |
| Directory 777 | 027 | 750 · rwxr-x--- |

| Leading digit | Where it matters | Effect |
|---|---|---|
| 1 · sticky (t) | Shared directory such as 1777 | With ordinary parent permissions, deletion or rename is generally limited to the file owner, directory owner or a privileged process. Contents have separate permissions. |
| 2 · SGID | Directory | New entries inherit its group. On an eligible executable it can set the effective group. |
| 4 · SUID | Eligible executable | Can set the effective user to the file owner during execution, subject to system restrictions. |

Lowercase `s` or `t` means the corresponding execute bit is also set. Uppercase `S` or `T` means it is clear.

**Ready for practice?** Close this sheet and try [one question](questions.md#day-1-and-day-2-recall) at a time. Leave the answer key closed until you have a prediction.

## Mixed permissions refresher

[Worked example and identity diagram](../notes/week1-day2-identity-and-permissions.md) · [Questions](questions.md#mixed-permissions)

- Directory r lists names. Search x resolves known names. File r permits reading after lookup.
- A sticky directory can deny removal even when parent wx is granted. Uppercase T still means sticky.
- Compute ordinary bits first, then check inherited SGID on new directories. Report both owner and group.
- [Open file refresher](../notes/week1-day1-filesystem-permissions.md) covers the difference between an existing FD and a new pathname lookup.
