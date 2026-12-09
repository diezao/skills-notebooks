## Count server errors

Create `/root/lab/count-errors.sh`. It takes a log file path as its first argument and prints **only** the number of lines whose status (field 5) is 500 to 599.

Be careful: a path or a byte count that contains `500` is not an error.
