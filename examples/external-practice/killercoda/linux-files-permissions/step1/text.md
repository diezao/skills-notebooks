## Find the world-writable files

In `/root/lab/project`, find every **regular file** that other users (not owner, not group) can write to.

Write their paths, relative to `/root/lab/project` and without a leading `./`, one per line and sorted, to `/root/lab/answers/world-writable.txt`.

Hint: `find` has a `-perm` test, and `sort` orders lines.
