# 🐧 Week 1, Day 1 — Linux files, links, hierarchy and permissions

> **Study checkpoint:** 2026-12-12 · **Skills:** L01 (primary), introductory L02 / L04 / L05 / S01  
> **Visual revision:** 2026-12-23 · **Status:** L01 needs revision; Lab A demonstrated on 2027-01-01. Permission practice pending.

Learn what Linux does, **why** it does it, and how to investigate it in an isolated security lab. You do not need to memorize every command.

## 🧭 Your mental map

```mermaid
flowchart TD
    A["📂 File name"] --> B["🧾 Inode / metadata"]
    B --> C["💾 Data blocks"]
    D["👤 User & groups"] --> E["🔐 Access checks"]
    E --> A
    F["⚙️ Running process"] --> G["📎 Open file descriptor"]
    G --> B
```

| If you want to understand… | Start here |
|---|---|
| What a filename really points to | [Inodes](#1-filesystem-inodes-and-data-blocks) |
| Why a backup and the original behave differently | [Links](#2-hard-links-and-symbolic-links) |
| Why an upgrade does not change a running app | [Version management](#3-symlinks-for-software-version-management) |
| Why deleting a log may not free space | [File descriptors](#4-file-descriptors-unlink-and-disk-space) |
| Why disk reports free space but creation fails | [Inode exhaustion](#5-inode-exhaustion) |
| Where Linux keeps applications, config and logs | [Hierarchy](#6-linux-filesystem-hierarchy) |
| Why applications run as separate users | [Least privilege](#7-principle-of-least-privilege) |
| Who can read, write or execute | [Permissions](#8-ordinary-permissions-owner-group-and-others) |
| Why a read-only file can still be deleted | [Directory permissions](#9-directory-permissions-are-different) |
| Practice and track your progress | [Lab](#10-practical-lab--planned-not-performed-by-learner-yet) · [Checkpoint](#11-checkpoint) |

**Reading pattern:** 👁️ Look at the diagram → 🧠 predict what happens → ⌨️ investigate in the lab → 🛡️ connect it to security. All inode numbers, outputs and application scenarios below are illustrative unless explicitly marked as historical evidence.

---

## 1. Filesystem, inodes and data blocks

### 👁️ What actually happens when you open a file?

```mermaid
flowchart TD
    P["📂 Directory entry<br/>app.log → 1024"] --> I["🧾 Inode #1024<br/>Owner, group, permissions<br/>Size, time, link count"]
    I --> D["💾 Data block mapping"]
    D --> C["File contents<br/>Application started"]
    classDef name fill:#dbeafe,stroke:#2563eb,color:#172554
    classDef meta fill:#fef3c7,stroke:#d97706,color:#451a03
    classDef data fill:#dcfce7,stroke:#16a34a,color:#052e16
    class P name
    class I,D meta
    class C data
```

| Component | Think of it as | Contains |
|---|---|---|
| 📂 Directory entry | Index entry | Name → inode number |
| 🧾 Inode | File identity record | File type, UID, GID, mode, timestamps, size, links, block mapping |
| 💾 Blocks | Storage | Actual file content |

**Mental model:** A filename is a label. An inode identifies the file within its filesystem. Blocks hold the content.

<details>
<summary>🔍 What changes when a file is created, written or renamed?</summary>

| Action | Directory entry | Inode | Content blocks |
|---|---|---|---|
| Create an empty file | New name | New inode | Usually no regular-file data blocks yet |
| Write content | Same | Metadata updates | Allocated as needed |
| Rename on same filesystem | Name changes | Normally same | Normally same |
| Move across filesystems | Copy then remove (normally) | New destination inode | Copied as needed |

- `touch` on an existing file updates timestamps rather than creating a new inode.
- An inode number is unique **within a filesystem**, not globally. Names and absolute paths are generally not stored in the inode.
- Linux resolves a path one component at a time, crossing mounts and following symbolic links where applicable.
- Metadata uses space even for empty files. Sparse files, delayed allocation and inline data can change allocation behavior.
- Filesystem block addresses are logical; SSD controllers may remap physical flash.

</details>

### ⌨️ Inspect the evidence

| Command | Look for |
|---|---|
| `ls -li app.log` | Inode number, permission string, hard-link count |
| `stat app.log` | Size, allocated blocks, inode, ownership, timestamps |

> [!TIP]
> A same-filesystem rename normally changes the name, not the file identity. Compare inode numbers alongside the filesystem identity.

---

## 2. Hard links and symbolic links

### 👁️ One file, three names

```mermaid
flowchart TD
    O["📄 original.txt"] --> I["🧾 inode 1024<br/>link count = 2"]
    H["📄 hard.txt"] --> I
    S["🔗 soft.txt<br/>separate inode 1025"] -. "stored pathname" .-> O
    I --> C["💾 Hello Linux"]
    classDef hard fill:#dbeafe,stroke:#2563eb,color:#172554
    classDef soft fill:#fef3c7,stroke:#d97706,color:#451a03
    classDef content fill:#dcfce7,stroke:#16a34a,color:#052e16
    class O,H,I hard
    class S soft
    class C content
```

- **Hard link:** another directory entry for the same inode; no privileged original name.
- **Symbolic link:** a separate file containing a target pathname; a relative target is resolved relative to the symlink's directory.

### 💥 Delete the original name, then recreate it

| Before deletion | After deleting the name | After recreating the name |
|---|---|---|
| original → inode 1024 | ❌ original missing | original → new inode 2048 |
| hard → inode 1024 | hard → inode 1024 | hard → inode 1024 |
| soft → original | ⚠️ dangling | soft → original → inode 2048 |

```mermaid
flowchart TD
    H["📄 hard.txt"] --> I["🧾 old inode 1024<br/>link count = 1"]
    I --> OLD["Hello Linux"]
    S["🔗 soft.txt"] -. "pathname" .-> O["📄 recreated original.txt"]
    O --> N["🧾 new inode 2048"]
    N --> NEW["Hello Kubernetes"]
    classDef old fill:#dbeafe,stroke:#2563eb,color:#172554
    classDef fresh fill:#dcfce7,stroke:#16a34a,color:#052e16
    class H,I,OLD old
    class O,N,NEW fresh
```

### ⚖️ Compare the rules

| Property | Hard link | Symbolic link |
|---|---|---|
| Points to | Same inode | Pathname |
| Original inode's link count | +1 | Unchanged |
| Duplicates 20 GB of content? | ❌ No | ❌ No |
| Crosses filesystems? | ❌ No | ✅ Yes |
| Links to a directory? | Generally no | ✅ Yes |
| Can refer to a missing target? | ❌ No | ✅ Yes |
| Original path removed | Other names still work | May dangle |
| Original path recreated | Still old inode | Resolves new file |

> [!IMPORTANT]
> In-place modification is different from replacing a file. If you overwrite the existing inode, all names that resolve to it see the change. If an editor replaces it with a new inode, hard links keep referring to the old one. A hard link is **not** an independent backup.

<details>
<summary>⌨️ Example commands (for revision after your attempt)</summary>

Inside a fresh personal scratch directory:

```bash
echo "Hello Linux" > original.txt
ln original.txt hard.txt
ln -s original.txt soft.txt
ls -li
readlink soft.txt
```

Predict and then test what happens after removing and recreating `original.txt`. The full guided example is in [section 10](#10-practical-lab--planned-not-performed-by-learner-yet).

</details>

---

## 3. Symlinks for software version management

Imagine you have several Java installations, but your launch scripts use one stable path.

```mermaid
flowchart TD
    S["Launch script<br/>/opt/java/current/bin/java"] --> C["🔗 current"]
    C --> J17["JDK 17<br/>selected before upgrade"]
    C -. "switch link" .-> J21["JDK 21<br/>selected afterwards"]
    J25["JDK 25<br/>installed, not selected"]
```

```text
/opt/java/
├── jdk-17/
├── jdk-21/
├── jdk-25/
└── current -> /opt/java/jdk-17
```

| Before | After switching to JDK 21 |
|---|---|
| New launch → JDK 17 | New launch → JDK 21 |
| Already-running JVM → JDK 17 | Already-running JVM normally stays on JDK 17 |

**Why?** The process has already loaded executable/library mappings. Changing a pathname does not replace a running process's mappings. Later pathname lookups can still see the new target. More on this in L02.

<details>
<summary>⌨️ GNU/Linux example (only in a personal lab or an approved change)</summary>

First confirm `current` is a symlink, not a real directory. For the initial example, assume it does not exist and the JDK directories are already installed:

```bash
ln -s /opt/java/jdk-17 /opt/java/current
ln -sfnT /opt/java/jdk-21 /opt/java/current
ls -l /opt/java/current
/opt/java/current/bin/java -version
```

| Flag | Meaning |
|---|---|
| `-s` | Symbolic link |
| `-f` | Replace existing destination as appropriate |
| `-n` | Do not dereference a destination symlink to a directory |
| `-T` | Treat destination as a single filename (GNU) |

A simple symlink replacement is not a guarantee of an atomic application rollout.

</details>

---

## 4. File descriptors, unlink and disk space

### 👁️ Two different ways to reach the same file

A **file descriptor (FD)** is a small integer returned when a process opens a file. The kernel uses it to track an open reference, including offset and access flags through an open file description.

```mermaid
flowchart TD
    P["⚙️ Java process"] --> FD["FD 5"]
    FD --> K["Kernel open file description<br/>offset + access flags"]
    K --> I["🧾 inode 1024"]
    N["📂 app.log directory entry"] --> I
    I --> B["💾 Log data"]
```

### 💥 Why deleting a log does not necessarily free space

```mermaid
flowchart TD
    A["rm removes app.log name"] --> B["Link count becomes 0<br/>if last name removed"]
    B --> C{"Still referenced<br/>by process?"}
    C -- Yes --> D["⚠️ Log blocks remain allocated"]
    C -- No --> E["✅ Storage can be reclaimed"]
    D --> F["Last reference released<br/>including relevant mappings"]
    F --> E
    classDef alert fill:#fef3c7,stroke:#d97706,color:#451a03
    classDef ok fill:#dcfce7,stroke:#16a34a,color:#052e16
    class D alert
    class E ok
```

Opening a 10 GB log does **not** mean all 10 GB is in RAM. Disk allocation, cached pages and process memory are different.

### 🧩 Same name, different file

```text
Java FD 5 → open file description → inode 1024 (old log)
cat app.log → fresh path lookup   → inode 2048 (recreated log)
```

Opening an existing file creates an open reference without adding a hard link or creating another file inode. If three processes have it open, unlinking its only name leaves three open references. After A exits and B closes its FD, C can still use it. Once C closes the last reference, storage can be reclaimed if no relevant mappings or other references remain. A dangling symlink keeps only its target path.

**Reading lsof** · For an illustrative row `java 4500 appsvc 5w REG`, the process is Java, PID 4500, running as appsvc with descriptor 5 open for writing. Suffixes r, w and u mean read, write and read/write. Entries like cwd and mem identify a working directory or mapping. A socket can also have a descriptor. Lookup visibility varies across users and containers.

### 📊 df vs du

| `df -h` | `du -sh` |
|---|---|
| Whole filesystem's allocation | Allocated space reachable through names in the selected directory |
| Counts still-allocated deleted-open storage | Ordinary traversal cannot see the missing name |
| Example: `df -h .` | Example: `du -sh .` |

If someone deletes a large log that a Java process still has open, `df` can still report the space as used while `du` no longer finds that log.

**Investigate:** `lsof +L1` can list open files with link count below 1. Visibility depends on permissions and namespaces; elevated access may be necessary in an authorized environment.

> [!WARNING]
> A difference between df and du is a clue, not proof of deleted-open files. Check the same filesystem and scope. Metadata, reserved blocks, mount boundaries, access permissions, sparse/shared files and hard-link accounting also matter. Recover using approved log rotation/reopen or a controlled restart if appropriate; do not blindly kill processes or delete live logs.

---

## 5. Inode exhaustion

### 🧾 Two separate limits

```mermaid
flowchart TD
    A["New file request"] --> B{"Free inode?"}
    B -- No --> X["❌ No space left on device"]
    B -- Yes --> C{"Required storage<br/>available?"}
    C -- No --> X
    C -- Yes --> D["✅ File creation can proceed<br/>if other checks pass"]
    classDef bad fill:#fee2e2,stroke:#dc2626,color:#450a0a
    classDef good fill:#dcfce7,stroke:#16a34a,color:#052e16
    class X bad
    class D good
```

**Illustrative situation, not real lab output:**

| Resource | Total | Used | Free | Status |
|---|---:|---:|---:|---|
| Disk blocks | 100 GB | 20 GB | 80 GB | 🟢 Space available |
| Inodes | 100,000 | 100,000 | 0 | 🔴 Exhausted |

Millions of tiny independent files (e.g. caches) can use all inodes while leaving most data blocks free.

- `df -h .` → storage allocation.
- `df -i .` → inode count and availability.
- Ten independent files use ten file inodes; one million independent files use one million file inodes, **100,000× more**, excluding directory/filesystem overhead. Hard-linked names share an inode.
- Ext4 normally provisions inode capacity at creation; other filesystems may allocate inodes dynamically.

> [!CAUTION]
> Never deliberately fill a real host filesystem or exhaust its inodes. Use a bounded disposable fixture. A full inode table is only one possible cause of an ENOSPC error.

---

## 6. Linux filesystem hierarchy

### 🗺️ A map of Linux

```text
/
├── home/       👤 Regular users
├── root/       👑 Root user's home
├── etc/        ⚙️ Configuration
├── opt/        📦 Add-on software
├── var/
│   ├── log/    🧾 Logs
│   └── lib/    💾 Persistent application state
├── tmp/        ⏳ Temporary files
├── usr/        🛠️ Programs, libraries, shared data
├── bin/        🔗 Essential commands (often -> /usr/bin)
├── proc/       ⚙️ Virtual process and kernel information
└── dev/        🔌 Device nodes and special files
```

**`/` is the root of the filesystem. `/root` is root user's home directory.** These locations are conventions, not inflexible rules. Temporary files may be cleaned automatically.

### ☕ Where would a Spring Boot application keep its files?

| Location | Purpose |
|---|---|
| `/opt/myapp/application.jar` | 📦 Application binary |
| `/etc/myapp/application.yml` | ⚙️ Configuration |
| `/var/log/myapp/application.log` | 🧾 Logs |
| `/var/lib/myapp/` | 💾 Persistent state |
| `/tmp/` | ⏳ Short-lived data |

Separating binaries, config, logs and state makes upgrades, backup, retention and access control easier. This is a fictional example.

---

## 7. Principle of least privilege

### 👤 First, who is a service account?

A **user** is an identity to which Linux assigns permissions. A **group** connects multiple users for shared access. A **service account** is an identity used to run an application or background process, instead of using a human's everyday account.

Imagine a synthetic Spring Boot app running as `appuser`:

```mermaid
flowchart TD
    D["👤 deployer<br/>manages releases"] --> X["📦 Application JAR"]
    D --> Y["⚙️ Config"]
    A["⚙️ App process<br/>runs as appuser"] -- "read" --> X
    A -- "read" --> Y
    A -- "write where required" --> L["🧾 Log / state directories"]
```

| Asset | Deployer / admin | Runtime account |
|---|---|---|
| App JAR | Manage | Read, not modify |
| Config | Manage | Read, not modify |
| Logs and state | Approved management | Only necessary access |

> [!IMPORTANT]
> Least privilege means giving each identity **only** the access needed for its task. If the app is compromised, limited privileges can reduce its impact. Check both file and parent directory permissions.

- YAML is usually read/interpreted by an app, not executed as a Linux program.
- `java -jar application.jar` reads the JAR; the JAR file itself need not have the Unix execute permission.
- A writable installation directory can allow replacement of a read-only JAR (see section 9).

This identity introduction is a preview, not a completed assessment of users/groups or service management.

---

## 8. Ordinary permissions: owner, group and others

### 👁️ Decode a real-looking listing

```text
-rw-r-----  1  root  appgroup  2048  Dec 11  application.yml

Break it into four pieces:
┌──────┬───────┬───────┬────────┐
│ Type │ Owner │ Group │ Others │
├──────┼───────┼───────┼────────┤
│  -   │  rw-  │  r--  │  ---   │
│ file │   6   │   4   │   0    │
└──────┴───────┴───────┴────────┘
Owner name: root  |  Group name: appgroup
```

The first character is the type (`-` file, `d` directory, `l` symbolic link); the next nine characters form **three groups of three**.

| Identity class | Read (4) | Write (2) | Execute (1) | Octal |
|---|:---:|:---:|:---:|:---:|
| Owner | ✅ | ✅ | ❌ | 6 |
| Group | ✅ | ❌ | ❌ | 4 |
| Others | ❌ | ❌ | ❌ | 0 |

`640 = 110 100 000` in binary.

| Mode | Owner | Group | Others |
|---|---|---|---|
| 755 | rwx | r-x | r-x |
| 644 | rw- | r-- | r-- |
| 640 | rw- | r-- | --- |

### 🔐 Which three bits apply to me?

```mermaid
flowchart TD
    U["Process wants file access"] --> O{"Effective UID<br/>matches owner?"}
    O -- Yes --> P["Use owner bits"]
    O -- No --> G{"File group matches<br/>a process group?"}
    G -- Yes --> Q["Use group bits"]
    G -- No --> R["Use others bits"]
```

The classes are **not added together**. This is the ordinary mode-bit rule; ACLs, Linux capabilities, root and additional security policies can change effective access.

`chmod` changes permission bits, not ownership. Avoid setting everything to `777` just to make an error disappear.

---

## 9. Directory permissions are different

### 🚪 Think of a directory as a room containing a list of names

| Bit | Regular file | Directory |
|---|---|---|
| r (4) | 👁️ Read contents | 📋 List entry names |
| w (2) | ✏️ Modify contents | ➕ Modify entries (normally needs x too) |
| x (1) | ⚙️ Execute, subject to other checks | 🚪 Search/traverse entries |

### 🔎 Why can I list names but not open a file?

```mermaid
flowchart TD
    A["📂 Directory"] --> R{"Read (r)?"}
    R -- Yes --> N["Can enumerate names"]
    R -- No --> L["Cannot enumerate names"]
    A --> X{"Search (x)?"}
    X -- Yes --> M["Can access a known name<br/>subject to file and ancestor checks"]
    X -- No --> P["Cannot resolve name<br/>or enter directory"]
```

| Effective directory rights | Plain ls names | Access known file name* | Modify ordinary directory entries** |
|---|:---:|:---:|:---:|
| r-- | ✅ | ❌ | ❌ |
| --x | ❌ | ✅ | ❌ |
| r-x | ✅ | ✅ | ❌ |
| -wx | ❌ | ✅ | ✅ |
| rwx | ✅ | ✅ | ✅ |

\* Assuming the referenced file and ancestors permit access.  
\** Assuming ordinary permissions and no additional restrictions; not limited to one's own entries unless additional rules (such as sticky bit) apply.

Without directory search permission, `ls -l` may list names but cannot fetch their metadata, so it may show question marks such as `-?????????` and errors.

### 💥 The read-only file trap

```mermaid
flowchart TD
    A["📂 Parent directory<br/>w + x granted"] --> B["📄 read-only app.jar<br/>file mode r--"]
    C["👤 Runtime account"] -- "write contents in place?" --> D["❌ Not allowed by file mode"]
    C -- "remove directory entry?" --> E["⚠️ May be allowed by parent mode"]
    E --> F["File integrity is not guaranteed<br/>by read-only mode alone"]
    classDef warn fill:#fef3c7,stroke:#d97706,color:#451a03
    class E,F warn
```

Creating, unlinking or renaming normally requires **w + x on the parent directory** (both parents for a cross-directory rename). The file's own write bit is not required to unlink it. All ancestors must allow traversal.

Sticky bit, immutable flags, read-only mounts, ACLs and security policy may impose further restrictions. See [Day 2](week1-day2-identity-and-permissions.md) for the sticky-bit and SGID review.

---

## 10. Practical lab — PLANNED (not performed by learner yet)

**Start small.** Use a fresh disposable directory on personal Linux/WSL, preferably its native Linux filesystem. No production data or sudo. Hermes can prepare the exercises, but you should decide and execute commands yourself.

| Exercise | Your task | Evidence to collect |
|---|---|---|
| 1 — Links | Compare a regular file, hard link and symbolic link | Inode numbers, link count and contents |
| 2 — Directory modes | Change permissions on your own disposable directory; predict listing versus access | Actual command output |
| 3 — Open FD | Open a small scratch file, unlink its name, investigate its remaining open reference | Before/after observations |
| 4 — Inodes and allocation | Compare storage and inode statistics | Output for the same filesystem |

Do one exercise at a time. Do not attempt a combined enterprise incident until you can explain the individual concepts. No actual lab results have been recorded here.

<details>
<summary>🧪 Optional guided link example — open only after attempting</summary>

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

**Expected, not observed:** hard.txt retains Hello Linux; soft.txt initially fails, then reads Hello Kubernetes after recreation. Compare inode numbers and link counts. Clean up only your own scratch files.

For the optional directory exercise, use an ordinary non-root user. Remove directory x, test listing vs traversal, restore x, then test unlink of a read-only scratch file with parent w+x. For FD practice, open a small Bash file descriptor, remove the path, read via the FD, then close it. See [quick commands](../quick-command.md) after trying independently.

</details>

---

## 11. Checkpoint

**Historical assessment — 2026-12-12.** This is a record of conversation-based understanding, not new practical evidence.

| ✅ Previously demonstrated in discussion | 🔁 Needs retrieval/retest |
|---|---|
| Same-filesystem rename | Symbolic link pathname vs inode (initially confused, later corrected) |
| Hard-link counts and in-place shared updates | Deleted-open files, RAM vs disk, df vs du |
| File count vs inodes after explanation (one arithmetic slip) | Inode exhaustion |
| /home vs /root and deployment layout | Directory x and access to known names |
| Least-privilege intent | Executable mappings vs FD; interpreting configuration vs executing code |
| Normal rwx/octal classes and deletion via writable/searchable parent | Ownership, user/group tools and special mode bits (not yet completed) |

**2027-01-01 follow-up** · [Review the mixed permissions case](week1-day2-identity-and-permissions.md), then start [practice B](../labs/revision-to-day3.md).

> [!NOTE]
> [Lab A](../labs/revision-to-day3.md) showed inode 12679 reused after deletion. When another hard link keeps the original inode alive, as in section 2, a new file on that filesystem cannot take its number. Once the original inode is freed, its number can be reused.

[Linux overview](../README.md) · [Quick commands](../quick-command.md) · [Revision questions](../revision/questions.md) · [Progress registry](../../PROGRESS.md)
