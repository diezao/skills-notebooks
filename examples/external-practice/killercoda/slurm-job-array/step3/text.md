## Find the failed task

Submit `/root/lab/mixed.sbatch` (a 4-task array in which one task fails on purpose) and wait for it to end. Use `sacct` to find which task failed. Write the task number and its state, separated by a space, to `/root/lab/answers/failed.txt`.

Hint: `sacct -X --name=lab-mixed --format=JobID,State,ExitCode`
