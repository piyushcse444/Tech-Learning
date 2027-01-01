## Session Hindsight Memory

CYBER-W01-2027-01-01-02 · 2027-01-01 · L01 Lab A

Hermes prepared the lab. The learner independently used ls, diff, cat, redirection and rm to test file identity. Appending to production.conf increased both hard-linked names from 91 to 111 bytes. The learner recognized that backup.conf cannot preserve the previous contents during an in-place edit.

The learner initially counted the symlink among regular files. The correction was two regular-file inodes plus one symlink inode. The symlink’s 28 bytes measure its stored pathname.

All five deletion predictions were correct. The learner observed a dangling link, recreated the target and verified matching contents through both paths. Inode number 12679 was reused, as anticipated. The symlink resolved by pathname.

Lab A is complete. L01 remains R pending permission practice. No reset was reported. Next, predict and verify service-account access in Lab B. Recheck the January 1 gaps in directory lookup, inherited SGID and sticky deletion. Would a symlink recover if the replacement received a different inode number?
