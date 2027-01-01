# Week 1 • Revision → practice → Day 3

**Proposed 30 Dec 2026 – 5 Jan 2027 · 6 hours · PLANNED**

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

## First practice session • after revision

Use an isolated disposable Linux scratch area and synthetic data. The Dec 23 lab branch documents a Docker environment without systemd. Check that the lab is available first. Use ordinary processes and loopback inside the lab. Leave service-unit exercises for a systemd-enabled environment.

**A · Release folder.** A developer labels a file “backup”. You have two equal-looking text files in one folder. Determine whether editing one in place would affect the other. Start read-only. Explain which evidence settles it. Test only on disposable fixtures.

**B · Config access.** A runtime account should read a dummy config. Predict its access from the supplied identity and file metadata, then test as that account. All parents permit traversal. Explain which permission class applied. Save directory faults for a later exercise.

**Move on** when you can explain both predictions using evidence. If one is unclear, repeat just that task with new names or modes. A hint counts as guided practice. Defer deeper questions about storage or special bits to the catch-up slot.

## Hermes setup brief

> Check the isolated personal lab. Prepare A only, using two tiny synthetic files with equal contents. Vary their relationship without revealing it. Verify setup privately and give me only the working folder, filenames and objective. I choose and run every exercise command. Wait for my prediction and output. If you cannot observe my terminal, request sanitized output. Give one hint only on request. After I explain A, prepare B with an ordinary test identity and one dummy config. Keep the host untouched. Provide a reset for just these fixtures. Record what I demonstrated and any hints separately. Do not mark a lab complete from setup alone.

[Revision sheet](../revision/day1-day2.md) · [Progress](../../PROGRESS.md)

> For C, use a fresh, private lab with two existing non-root test identities and a shared group. Prepare a group-writable directory with SGID and sticky enabled, no default ACL and a known mask. Check the fixture privately. Give me the account names, scratch path and goal only. I run the tests. Reset only this exercise after review. If suitable isolation is unavailable, stop setup and report the limitation.

**Evidence pending** · For each task capture prediction, sanitized output, explanation, help received and reset status.
