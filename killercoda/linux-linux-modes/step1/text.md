# Set and read a file mode

In `/root/lab/conf`{{exec}}, change `app.conf` so that:

- its owner can read and write it;
- its group can only read it;
- everyone else has no access.

Do not change the content. Then print the file's octal mode, its owner and its name on one line (the `stat` command can do this with a format string) and save that line into `/root/lab/result.txt`.

Press **Check** when you are done.
