## Session Hindsight Memory

CYBER-W01-2027-01-02-01 · 2027-01-02 · L01 Lab B

Hermes prepared the lab. The learner independently inspected permissions and tested access as appsvc. In config, names were visible but child metadata and content were inaccessible. Inbox listing and traversal failed because the account lacked group membership.

The learner initially combined owner and group bits. In outbox, owner permissions alone applied. The learner entered the directory, saw listing denied, wrote a report, read its contents, inspected its metadata and removed it. The learner correctly explained how write and search permit entry changes without directory read access.

The inbox redesign was guided and remains untested. Earlier mistakes included broadening access to unrelated users. File reads require file read permission as well as path traversal. Lab B is complete. L01 remains R pending mixed permissions and delayed recall. Next, predict and verify inherited group, complete child modes and sticky deletion in Lab C. Recheck why a writable file may resist deletion.
