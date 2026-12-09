## Pause a process

Pause `lab-worker-a` without terminating it (`SIGSTOP`). Then read its state letter from `ps -o stat= -p PID` and write the first letter to `/root/lab/answers/state.txt`.

Resume it afterwards with `SIGCONT` if you like; the check only needs the file and a pause you actually did, so do the check before resuming.
