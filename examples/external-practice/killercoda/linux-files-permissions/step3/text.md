## Prepare a shared directory

The group `labteam` exists. Make `/root/lab/project/shared` belong to that group, let the group write to it, and make new files inherit the group (setgid bit). The owner keeps full access, others may read and enter.

Check with `stat -c '%a %G' /root/lab/project/shared`; the result should be `2775 labteam`.
