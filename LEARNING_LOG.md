# Learning log (append-only)

## 2026-12-06 — Initial setup
- Created starter roadmap, templates and progress baseline.
- No study session or practical lab has been verified by this entry.
- Next: Linux + networking baseline.
- Context handover: [HANDOVER.md](HANDOVER.md).

## 2026-12-22 — Career direction and workflow planning (no new assessment)
- Learner selected defensive cybersecurity with emphasis on regular PSU, public-sector bank and government roles; road map and profile templates revised accordingly.
- No learner lab, technical assessment, official vacancy review or Hindsight ingestion confirmed in this planning entry. Prior skill status and evidence retained.
- Next: complete pending L01 revision and isolated Linux labs; later assess role-specific requirements from official notices.

## Entry format
Use templates/session-summary-template.md. Include actual time, topics, what was attempted, evidence, misconception/failure, feedback, due revision, and next step. Never fabricate completion. Corrections append a dated note referencing the original entry.

## 2026-12-30 — L01 revision planning

Learner reports prior coverage of Days 1–2. Prepared [revision notes](01-linux/revision/day1-day2.md) and [practice plan](01-linux/labs/revision-to-day3.md). No new commands, assessed answers, mistakes or study duration recorded. L01 stays R. Next check file identity, then access decisions.

## 2027-01-01

**L01 · Written revision, duration unrecorded.** Learner correctly predicted the old inode after recreation and all four outcomes for hard links, a dangling symlink and an existing FD. The initial idea that an FD creates another inode was corrected. Service accounts limit exposure according to granted access. Reviewed lsof and storage diagnostics without running them.

Directory answers initially required write for traversal and treated file read permission as enough without parent search. After correction the learner missed the known-name metadata case again but answered the wx case correctly under the intended mode. Tutor correction: the exercise printed an invalid mode string. The intended mode was 0703 (`drwx----wx`). Exclude the typo from learner errors.

The learner answered the standalone sticky, SUID and SGID examples correctly after explanation. In the combined case they predicted 0640 and the correct read/write outcomes, omitted the group, gave 0750 instead of 2750 and allowed deletion despite sticky. T versus t was unfamiliar. [Worked correction](01-linux/notes/week1-day2-identity-and-permissions.md).

L01 remains R. No learner or agent lab execution recorded this session. Next [task A](01-linux/labs/revision-to-day3.md). See [review dates](PROGRESS.md#revision-queue).

## 2027-01-01 · Lab A complete

[Independent learner evidence](01-linux/labs/revision-to-day3.md) covers metadata, hard-link writes, dangling symlink failure and recovery, and inode reuse. Phase 3 predictions 5/5. Earlier corrections covered inode types and symlink length. Duration and reset unreported. L01 remains R pending permission practice. Next B, then C and delayed recall.

## 2027-01-02 · L01 Lab B

[Independent tests and guided inbox design](01-linux/labs/revision-to-day3.md#lab-b-evidence). Learner explained owner -wx after earlier class-selection correction. No inbox change tested. Duration unknown. Lab C and delayed recall pending. L01 stays R.
