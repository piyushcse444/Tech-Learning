# Starter questions (no answers here)
1. What is the difference between a process and a service?
2. Why can a directory's execute permission matter even if a file is readable?
3. What differs between a pipe and redirecting stdout to a file?
4. Why can free disk space and a failing write coexist?
5. Does a listening TCP port prove the service is healthy?

## Day 1 and Day 2 recall

1. Two files have identical bytes. What evidence shows whether they share a file identity?
2. What can a user do with directory search permission but no directory read permission?
3. A file is owned by deploy, group readers, mode 640. What can a non-owner member of readers do if all parents allow traversal?
4. What does sticky mode change in a shared directory? Does it prevent editing a writable file?
5. A program requests 666 with a 077 mask and no default ACL. Predict the result.
6. Why could a log occupy storage after its final name disappears?

## Mixed permissions

Use ordinary unprivileged Linux permissions, accessible ancestors and no default ACLs. Predict first.

1. Directory x only, file 000. Which operations succeed among listing the directory, inspecting a known file's metadata and reading its contents?
2. Directory r only. Why might a detailed listing display filenames and errors together?
3. A directory owned by root and group writers has mode 3770. Two members Ana and Dev share it. Ana creates a file requesting 0666 and a subdirectory requesting 0777 under umask 0007. Give owner, group and full modes. Can Dev edit, rename or remove Ana's file?
4. What does the final T in drwxrws--T tell you? What changes if it becomes t?
5. An ordinary user launches an eligible SUID binary owned by a non-root user. Whose effective UID applies if SUID is honoured? What happens to the shell?
6. A process keeps writing through an FD after a log is deleted and recreated. What would you compare before assuming the new file is receiving writes?
