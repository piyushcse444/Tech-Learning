# Week 1 • Revision → practice → Day 3

**Proposed 30 Dec 2026 – 5 Jan 2027 · 6 hours · A and B complete · C pending**

The learner reports studying Days 1–2. Combine their review, then move to processes. This schedule replaces the earlier daily sequence for this week only. If time is short, use the catch-up day rather than doubling the next session.

| Date | Time | One objective | Evidence |
|---|---:|---|---|
| Wed 30 Dec | 60 min | [Revise L01](../revision/day1-day2.md) for 20 min, then attempt the two short tasks below, 20 min each | A prediction and observation for each |
| Thu 31 Dec | 30 min | Day 3 · L02. Identify the owner, PID and parent of one lab process | Explain how its account affects file access |
| Fri 1 Jan | 30 min | L02/N02. Match a dummy loopback listener to its process | Explain what a listening port proves |
| Sat 2 Jan | 75 min | N01/N02. Draw a local client → address → port → process flow. Compare a running and stopped dummy service | Identify the first difference |
| Sun 3 Jan | 90 min | N02/S01. Compare a successful request with a denied request in a local toy app | Explain the response using the lab access rules |
| Mon 4 Jan | 30 min | Catch up or repeat the weakest task without hints | Record independent versus guided work |
| Tue 5 Jan | 45 min | Review a single unfamiliar symptom from the week | Give a 60-second interview explanation covering evidence, cause and verification |

## Lab A evidence · 2027-01-01

Hermes reported preparing an isolated four-name variant. The learner independently chose and ran the commands as an ordinary lab user. Evidence comes from the supplied output. No reset reported.

| Entry | Inode | Initial bytes | After append | After recreation |
|---|---|---:|---:|---:|
| application.conf | 12679, later reused | 91 | 91 | 10 |
| recovery.conf | 12681 | 28 | 28 | 28 |
| backup.conf and production.conf | 12669, link count 2 | 91 | 111 | 111 |

- The learner identified both hard links and the symlink using `ls -li`. Appending to production changed both hard-linked names. This backup cannot preserve the earlier contents after an in-place edit.
- All five deletion predictions were correct. After unlink, the symlink remained visible and reading it failed with “No such file or directory”. Recreating the target restored access. Both final comparisons within the pairs produced no differences. The two sets differed.
- The learner correctly predicted that inode reuse was possible. The same number at two different times does not establish continuous identity. The link followed its stored path, regardless of the new inode number.
- Initial corrections covered counting two regular-file inodes plus one symlink inode, and distinguishing pathname length from target size. Rename was predicted only.

## Lab B evidence

**2027-01-02 · L01 · Completed investigation.** Hermes prepared the synthetic lab. The learner ran the commands as appsvc and shared terminal output. No access changes or reset reported.

| Directory | Selected bits | Observed |
|---|---|---|
| config · root:root 0744 | others r-- | Saw app.conf with a lookup error. Could inspect config itself. Child metadata, cd and cat failed. |
| inbox · root:lab-inbound 0770 | others --- | Listing and entry denied. id showed appsvc and appsync. The group file listed deploy. |
| outbox · appsvc:appsvc 0350 | owner -wx | Entered successfully. Listing failed. Wrote and read a known report, inspected mode 0644 and size 19 bytes, then removed the entry without a reported error. |

**Reasoning.** The learner initially combined owner and group permissions. Owner bits alone applied. After feedback the learner correctly explained how creating and deleting entries can work without listing names. Reading used the report's own owner read bit. The command used for writing could also truncate a pre-existing file. Use a guaranteed fresh name in future.

**Design exercise only.** After hints the learner proposed deploy ownership, a reader group and 0750. For group inheritance the reviewed model uses 2750 and creation mask 0027, yielding 0640 files and 2750 subdirectories under usual requests without default ACLs. The live inbox remained unchanged. Test inheritance and sticky rules separately in C.

## First practice session • after revision

Use an isolated disposable Linux scratch area and synthetic data. The Dec 23 lab branch documents a Docker environment without systemd. Check that the lab is available first. Use ordinary processes and loopback inside the lab. Leave service-unit exercises for a systemd-enabled environment.

**A · Release folder.** A developer labels a file “backup”. You have two equal-looking text files in one folder. Determine whether editing one in place would affect the other. Start read-only. Explain which evidence settles it. Test only on disposable fixtures.

**B · Config access.** A runtime account should read a dummy config. Predict its access from the supplied identity and file metadata, then test as that account. All parents permit traversal. Explain which permission class applied. Save directory faults for a later exercise.

**C · Shared reports.** Predict the owner, group and full modes of new entries, then check whether a second user can rename a disposable report. Explain the evidence.

**Move on** when you can explain both predictions using evidence. If one is unclear, repeat just that task with new names or modes. A hint counts as guided practice. Defer deeper questions about storage or special bits to the catch-up slot.

## Hermes setup brief

> Prepare B only in an isolated disposable lab, with one synthetic config, traversable parents and a non-root runtime account. Check the baseline privately. Give me only the account, path and objective. I choose and run commands. Wait for my prediction and sanitized output. Give hints only on request. Keep A intact and offer a B-only reset.

[Revision sheet](../revision/day1-day2.md) · [Progress](../../PROGRESS.md)

> For C, use a fresh, private lab with two existing non-root test identities and a shared group. Prepare a group-writable directory with SGID and sticky enabled, no default ACL and a known mask. Check the fixture privately. Give me the account names, scratch path and goal only. I run the tests. Reset only this exercise after review. If suitable isolation is unavailable, stop setup and report the limitation.

**Evidence pending for C** · For each task capture prediction, sanitized output, explanation, help received and reset status.
