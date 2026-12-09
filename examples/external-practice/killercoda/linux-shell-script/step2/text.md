## Use exit codes

Extend the script:

- If the file does not exist, print a message to **standard error**, print nothing on standard output and exit with status `2`.
- Otherwise print the count as before, and exit with status `1` if the count is greater than 10, or `0` if it is 10 or less.

Check with `echo $?`.
