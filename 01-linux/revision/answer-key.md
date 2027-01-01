# Linux starter answer key
1. A process is an executing program instance; a service is a managed workload that may have multiple processes.
2. Directory traversal requires execute permission along the path; file permissions alone are insufficient.
3. A pipe connects one stream to another command's input; redirection points a stream to a file or descriptor.
4. Examples: permissions, quota, inode exhaustion, read-only mount or another filesystem. Confirm evidence.
5. No; application protocol, dependencies and health may fail after connection.

## Day 1 and Day 2 recall

1. Compare device and inode together for the two regular files at the same time. Equal bytes alone are insufficient.
2. Enter or resolve a known name if ancestors and target allow it. Listing names requires read.
3. The group class grants read only. Deleting the entry is a separate parent-directory decision.
4. Sticky limits removal and rename by other users, with exceptions for the directory owner and privileged processes. It does not control in-place writes.
5. 600. The mask removes all group and other bits.
6. A process can retain an open reference. Check for evidence before attributing a disk discrepancy to this cause.

## Mixed permissions

1. Metadata only. Listing needs directory r. Reading needs file r.
2. Names are visible through r. The missing x blocks metadata lookup for each child.
3. Both are Ana's and group writers. File 0660, directory 2770. Dev can edit the file in place. Sticky prevents rename and removal by Dev. Only SGID carries into the subdirectory.
4. T means sticky with others x absent. Changing it to t adds others x while sticky remains set.
5. The executable owner's effective identity applies at launch. The calling shell retains its identity.
6. Compare the open file's device and inode with the current path's device and inode. The old FD can still point to a different, unlinked file.
