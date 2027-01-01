# Linux Day 2 · Who can do what?

**L01 · 2027-01-01** · [Day 1](week1-day1-filesystem-permissions.md) · [Quick commands](../quick-command.md) · [Independent lab](../labs/revision-to-day3.md)

## 1 · A service runs as a user

A **service account** is a Linux identity assigned to a workload. A Tomcat process running as `appsvc` gets the access of that identity and its groups. Its shell may block interactive login while the service manager can still start the process. A dedicated name alone guarantees no isolation. Check accessible config, logs, credentials and shared directories.

```text
deploy  ── manages ──► application.jar
appsvc  ── reads   ──► application.jar
        └─ writes  ──► logs/
```

Linux normally picks one class for each path component. Check owner first, then matching group including supplementary groups, then others. Assume ordinary unprivileged access throughout, without extra ACLs or security policies.

## 2 · A name, its metadata and its contents

```text
List names          → directory r
Enter a directory   → directory x
Look up a known name → directory x → metadata
Read a known file   → directory x → file r → contents
Change an entry     → parent w+x → check sticky restrictions
```

Each earlier directory in the path must allow traversal. For a regular file named config.yml, assume file read access and a plain listing without aliases.

| Directory rights | List names | Detailed listing of directory contents | Inspect known file metadata | Read known file |
|---|---|---|---|---|
| `r--` | Yes | Names, errors and possibly question marks | No | No |
| `--x` | No | No | Yes | Yes |
| `-wx` | No | No | Yes | Yes |
| `r-x` | Yes | Yes | Yes | Yes |

**The subtle case** — `ls -l folder` needs to discover names and look up each entry. With `ls -l folder/config.yml`, you supplied the name. Search permission is enough to retrieve metadata even when the file mode is 000. To read the bytes you still need file read access.

## 3 · Real and effective identity

```text
piyush's shell  →  program owned by rahul, mode 4755
                    real UID       piyush
                    effective UID  rahul
shell resumes   →  piyush
```

In this example the program is an eligible executable and Linux honours SUID. The real UID identifies the original user here. The effective UID normally governs access. The program can drop privileges. The parent shell retains its own identity.

A typical local password setup keeps account details in /etc/passwd and password hashes and ageing information in /etc/shadow. A controlled password-change program can update an authorized record without granting every user direct write access to the entire file.

| Special bit | Position | On an executable when honoured | On a directory |
|---|---|---|---|
| 4 · SUID | Owner x | Effective UID becomes file owner | No usual Linux inheritance effect |
| 2 · SGID | Group x | Effective GID becomes file group | New children inherit the group. New subdirectories normally inherit SGID too. |
| 1 · Sticky | Others x | No ordinary executable role | Restricts removal and rename even when parent wx is granted |

**Read both bits at once.** Lowercase means the matching execute bit is on. Uppercase means it is off. The special bit stays enabled in both cases.

| Pair | Execute on | Execute off |
|---|---|---|
| Owner | `rws` | `rwS` |
| Group | `r-s` | `r-S` |
| Others | `rwt` | `rwT` |

## 4 · Work through the shared project

```text
/project   d  rwx  rws  --T    root  developers
              7    7    0      special digit 2 + 1 = 3
           mode 3770
```

Piyush and Rahul belong to developers. Piyush creates both entries with umask 0027, no default ACL and the usual requested modes.

```text
/project  root:developers  3770
├── report.txt  piyush:developers  0640  -rw-r-----
└── backend/    piyush:developers  2750  drwxr-s---
```

1. **Owner** comes from the creator. The parent SGID selects developers as the group.
2. **Ordinary bits** come from requested mode AND the inverse of the mask. Files request 0666 here, yielding 0640. Directories request 0777, yielding 0750. Existing entries keep their modes.
3. **Inherited bits** add SGID to backend, giving 2750. Sticky stays on the parent. A regular text file does not automatically inherit SGID.
4. **Rahul** can read the report. Group r-- denies in-place editing. The sticky parent blocks deletion because Rahul owns neither file nor directory and lacks special privileges. The uppercase T still applies to him even though he uses the group class.

> **Mask check** · A file requested as 0666 with mask 0033 becomes 0644. Removing an already absent x changes nothing. Arithmetic subtraction would give the wrong result.

[Try the recall questions](../revision/questions.md#mixed-permissions) before opening the answer key.
