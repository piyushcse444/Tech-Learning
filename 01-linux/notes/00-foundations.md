# Linux intermediate foundations (starter)
Status: reference, not evidence of mastery.
- A path names a filesystem object; a directory contains entries referencing filesystem objects. Hard and symbolic links behave differently.
- Permissions distinguish owner, group and others; directory execute means traversal. ACLs and privileged processes can affect access.
- A process is a running instance with PID, state, memory, open descriptors and environment. A service is a managed workload, not necessarily one process.
- Standard streams are stdin (0), stdout (1), stderr (2). A pipe connects stdout to another command's stdin, while redirection changes stream destinations.
- Exit status describes the command outcome; output is not equivalent to success. Quoting affects shell expansion.
- A listening socket shows a process has bound an endpoint; it does not prove application health.
- Disk usage and filesystem capacity answer different questions. Identify the resource constraint before changing a setting.
Questions to expand: what differs between a process, service and container? Why might an existing file be inaccessible? What does an out-of-space error actually indicate?
