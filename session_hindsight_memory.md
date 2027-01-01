## Session Hindsight Memory

CYBER-W01-2027-01-01-01 · 2027-01-01 · L01 revision · L02 and L04 preview

The learner correctly predicted that a process keeps writing to the old inode after a pathname is recreated. Opening an existing file adds a reference without creating a new inode. The learner also correctly predicted that a dangling symlink cannot keep the target’s data allocated.

Directory traversal initially seemed to require write access. Search permission alone allows known-name lookup. Directory read permission lists names. The learner missed the metadata case twice before answering a later variation correctly.

Standalone SUID, SGID and sticky examples were answered correctly after explanation. In the combined case, the learner correctly predicted file mode 0640 and group read-only access, omitted the inherited group, missed SGID in directory mode 2750 and allowed deletion despite sticky. Uppercase T means sticky remains enabled while others lack execute permission.

L01 remains R. No terminal evidence was provided. Next, independently compare two synthetic files in practice A. Then verify account access in B. Recheck which special bits a subdirectory inherits and who may rename a shared file.
