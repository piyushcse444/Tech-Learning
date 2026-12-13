# Week 1, Day 1 — Linux files, links, hierarchy and permissions

Study checkpoint: 2026-12-12 | Skills: L01, introductory L02/L04/L05/S01.
Scope: concepts discussed and oral/text assessment only; no learner terminal output or delayed practical validation received. Examples are synthetic and intended for personal Linux/WSL labs. Sticky bit is the next lesson, not completed.

## 1. Filesystem, inodes and data blocks

A Linux filesystem organizes names, metadata and content separately. For a typical ext4 regular file:

```text
Directory entry: app.log -> inode 1024
                              |
                              +-- type, owner UID, group GID, mode
                              +-- size, timestamps, hard link count
                              +-- mapping to filesystem data blocks/extents
                                                   |
                                                   +-- file contents
```

The directory entry associates a name with an inode number in that filesystem. An absolute path is resolved component by component through directories (and mount points or symlinks as applicable). Inodes are unique within a filesystem, not globally; an inode does not generally store the filename or absolute path. An inode is metadata, not the file content itself (some filesystems can store small payloads inline). Filesystem block addresses are logical; SSD controllers can remap physical flash locations.

- Creating a nonexistent empty file with `touch` allocates an inode and directory entry. Usually no regular-file data blocks are needed yet; metadata still consumes space. Touching an existing file updates timestamps instead.
- Writing data allocates blocks as required; delayed allocation, sparse files and filesystem features can change when and how much space is allocated.
- Renaming a regular file within one filesystem normally changes directory entries, not its inode or data blocks. Across filesystems, `mv` normally copies and removes the source.
- `ls -li` displays inode numbers, mode, link count and other listing fields. `stat` shows metadata including size, allocated blocks and timestamps.

## 2. Hard links and symbolic links

A hard link is another directory entry naming the same inode. There is no privileged "original" name. A symbolic link is a distinct file with its own inode and a stored target path; a relative target is interpreted relative to the directory containing the symlink.

| Property | Hard link | Symbolic link |
|---|---|---|
| Reference | Same inode | Target pathname |
| Target inode link count | Increases by one | Unchanged |
| Additional 20 GB for a 20 GB source? | No, just directory metadata | No, only link metadata/payload |
| Can cross filesystems? | No | Yes |
| Can refer to directory? | Generally prohibited | Yes |
| Can refer to a missing target? | No | Yes |
| Target pathname renamed/deleted | Other hard links remain valid | May become dangling |
| Target pathname recreated | Still names old inode | Resolves new file |

Example (assuming independent names and a normal local Linux filesystem):

```bash
echo "Hello Linux" > original.txt
ln original.txt hard.txt
ln -s original.txt soft.txt
ls -li
```

If original and hard link share inode 1024, its link count is 2. The symlink has another inode and stores the path original.txt. Removing original.txt decrements the old inode count to 1. hard.txt still works; soft.txt fails because its pathname is missing. Recreating original.txt allocates a different inode while the old inode remains linked.

| Stage | original.txt | hard.txt | soft.txt |
|---|---|---|---|
| Initial | Hello Linux | Hello Linux | Hello Linux |
| After rm original.txt | Missing | Hello Linux | Dangling |
| After echo "Hello Kubernetes" > original.txt | Hello Kubernetes | Hello Linux | Hello Kubernetes |

If instead you overwrite an existing original.txt in place with shell redirection, all three names initially resolve to the same file and see the new content. If an editor or deployment tool replaces the file by renaming a new inode over the old path, hard links keep referring to the old file. A hard link is not an independent backup: in-place corruption or modification affects every hard link.

## 3. Symlinks for software version management

Keep separate installed directories and select one via a symlink:

```text
/opt/java/current -> /opt/java/jdk-17
/opt/java/jdk-17/
/opt/java/jdk-21/
/opt/java/jdk-25/
```

After checking that current is a symlink (not a real directory), GNU Linux commands can switch it:

```bash
ln -s /opt/java/jdk-17 /opt/java/current
ln -sfnT /opt/java/jdk-21 /opt/java/current
ls -l /opt/java/current
/opt/java/current/bin/java -version
```

-s makes a symlink, -f replaces the destination, -n avoids dereferencing a destination symlink to a directory, -T treats the destination as a single filename (GNU). The first command assumes current is absent. Use a personal lab or approved change procedure; a simple link replacement is not guaranteed to be an atomic rollout.

Already-running JVMs do not automatically upgrade when the link changes. The executable and libraries are mapped into process virtual memory when loaded. New launches through current resolve the new path; existing processes normally continue with the old executable. Later path lookups can still be affected. Full process loading, paging and mappings are deferred to L02.

## 4. File descriptors, unlink and disk space

A process opens a file and receives an integer file descriptor (FD). The kernel tracks open file descriptions, including offsets and access flags, which reference the file.

```text
Process FD table -> open file description -> file/inode -> data blocks
Directory entry ----------------------------^
```

Removing the last directory entry sets the hard link count to zero. If an application still has the file open, it can keep reading/writing it; storage remains allocated until the last relevant reference is released (including mappings where applicable). Opening a 10 GB file does not require loading all 10 GB into RAM: cached/buffered pages are distinct from disk allocation.

Example: a running Java service keeps a 10 GB log open after rm. The filename disappears, but disk space is not released. Diagnose using `lsof +L1` (may require sudo; permissions and namespaces affect visibility). Prefer an approved application log-reopen/rotation operation or controlled restart if necessary, not indiscriminate process killing. Do not delete live production logs as a routine space recovery procedure.

### df vs du

| Command | Meaning |
|---|---|
| df -h | Filesystem allocation and available space, human-readable |
| df -h . | Allocation on the filesystem containing current directory |
| du -sh /var/log | Total allocated space of reachable entries under /var/log, human-readable |
| df -i . | Inode totals/usage/free for current filesystem |

df uses filesystem statistics; du traverses named files and directories, normally counting allocated blocks and avoiding double-counting hard links within one invocation. Deleted-but-open files still occupy disk space but cannot normally be found by ordinary du traversal. Other differences can arise from metadata, reserved blocks, mount boundaries, permissions, sparse files and filesystem sharing. Compare the same scope, not a directory total against an unrelated mount.

## 5. Inode exhaustion

An ext4 filesystem can have free data blocks but no available inodes. Creating a new regular file then fails with "No space left on device" even if df -h shows free storage. First verify the correct filesystem (`df -h .`); then check `df -i .`. Other causes exist, so treat this as a diagnosis to verify rather than a universal rule.

Ext4 normally provisions inode capacity at filesystem creation; other filesystems may allocate inodes dynamically. Millions of independent tiny cache/session/temp files can consume all inodes. Ten independent files need ten file inodes; one million independent files need one million file inodes (100,000 times more), excluding directory and filesystem overhead. Hard-linked names do not each consume a new file inode.

## 6. Linux filesystem hierarchy

| Path | Typical purpose |
|---|---|
| / | Root of the filesystem namespace |
| /home | Regular users' home directories (convention) |
| /root | Root user's home, not the root of the filesystem |
| /etc | Host/application configuration |
| /opt | Add-on or third-party software |
| /var | Variable data: logs, caches, state, spool |
| /var/log | Logs |
| /var/lib | Persistent application/system state |
| /tmp | Temporary files; may be cleaned automatically |
| /usr | Installed programs, libraries and shared data |
| /bin | Essential commands; often a symlink to /usr/bin on modern systems |
| /proc | Virtual process and kernel information |
| /dev | Device nodes and special devices |

These are conventions rather than universal requirements. Synthetic Spring Boot deployment:

```text
/opt/myapp/application.jar
/etc/myapp/application.yml
/var/log/myapp/application.log
/var/lib/myapp/              # state
/tmp/                        # short-lived data
```

Separating binaries, configuration, logs and state makes upgrades, retention, backup and access control easier.

## 7. Principle of least privilege

A dedicated runtime identity (appuser) should be able to read its JAR/config, and write logs/state only where needed. A separate administrator/deployer identity owns and manages binaries/configuration. Both file and parent directory permissions matter: a runtime user that can write and traverse the installation directory may replace a read-only JAR.

YAML is read/interpreted by an application, not normally executed by Linux. Unapproved configuration changes can change application behavior, weaken security or prevent startup. A JAR can contain executable Java bytecode; java -jar reads it, so the JAR itself does not require the Unix execute bit. Restrict integrity-sensitive file and directory writes.

## 8. Ordinary permissions: owner, group and others

Example:

```text
-rw-r----- 1 root appgroup 2048 Dec 11 application.yml
```

First character is the file type (- regular, d directory, l symlink); following nine characters are owner/group/others triples rwx. On ordinary discretionary access checks, Linux selects owner if effective UID matches; otherwise matching group (including supplementary groups); otherwise others. The classes are not added together. ACLs and other controls may change the effective result. Root/capabilities can bypass many discretionary checks.

| Bit | Value |
|---|---:|
| r | 4 (100) |
| w | 2 (010) |
| x | 1 (001) |
| - | 0 |

-rw-r----- = 640 = 110 100 000. Owner read/write; matching group read; others none. 755 = 111 101 101. 644 = owner read/write, group/others read. chmod changes mode, not ownership; avoid granting 777 simply to solve access problems.

## 9. Directory permissions are different

| Bit | Regular file | Directory |
|---|---|---|
| r | Read file contents | Enumerate entry names |
| w | Modify contents | Modify entries, normally with x |
| x | Execute program (subject to other requirements) | Search/traverse entries |

With directory r but no x, names may be listed but cd and access by name fail; ls -l may show missing metadata. With x but no r, a known entry may be accessed if the file permits it, but directory listing is denied. All ancestor directories need traversal permission. To create, unlink or rename ordinary entries, a user generally needs w+x on the parent directory (both parents for a rename across directories). File write permission is not required to unlink a file; sticky bit, immutable flags, read-only mounts, ACLs and security policy can impose further restrictions.

Practical security consequence: giving an application r-- on its JAR but w+x on the parent directory is not sufficient to protect the JAR from replacement.

## 10. Practical lab — PLANNED (not performed by learner yet)

Use a fresh disposable directory on personal Linux/WSL, preferably its native Linux filesystem. No production data, sudo or destructive shared-system operations.

```bash
lab=$(mktemp -d)
cd "$lab"
echo "Hello Linux" > original.txt
ln original.txt hard.txt
ln -s original.txt soft.txt
ls -li
stat original.txt
rm original.txt
cat hard.txt
cat soft.txt
echo "Hello Kubernetes" > original.txt
ls -li
cat original.txt
cat hard.txt
cat soft.txt
df -h .
df -i .
du -sh .
```

Expected: hard.txt retains Hello Linux; soft.txt initially fails, then reads Hello Kubernetes after recreation. Compare old and new inode numbers and counts. Record actual results, not just expected outputs.

Optional directory exercise (ordinary non-root user, same disposable lab): create a directory and a dummy readable file, remove only directory x, test listing versus traversal, restore x, set file read-only and test unlink with parent w+x. For FD practice, open a small scratch file with a Bash FD, unlink its path, read the still-open FD and close it. Full commands are in the quick command file. These are suggested experiments, not observed outcomes.

## 11. Checkpoint

Demonstrated correct reasoning in conversation: same-filesystem rename, hard link counts and in-place shared updates, number of files versus inodes after explanation (one arithmetic slip), /home and /root, deployment path layout, least privilege intent, normal rwx/octal classes and deletion via writable/searchable parent.

Needs retrieval/retest: symlink target path versus inode (initially confused, later recognized path-based behavior); deleted-open files and RAM vs disk; df vs du; inode exhaustion; directory x and known-name access; runtime executable mapping vs FD; interpreting configuration vs executing code. Full L01 is not verified: ownership/user/group tools and special mode bits still pending. Sticky bit question at /tmp is the next unanswered topic.

Next: answer sticky bit question, then ownership, users/groups, umask, special permissions; run and report personal labs; continue L02–L04 and networking baseline. No independent practical or delayed recall evidence yet.
