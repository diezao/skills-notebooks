# Loop safely and unsafely

Count how many times a loop body runs in two ways, from inside `/root/lab/files`{{exec}}:

- a `for` loop over a glob that matches the `.txt` files (the safe way);
- a `for` loop over the unquoted output of `ls` (the unsafe way).

Write one line into `/root/lab/result.txt` in exactly this form, with your two counts in place of the letters:

`safe=N unsafe=M`

Do not rename or delete the files.

Press **Check** when you are done.
