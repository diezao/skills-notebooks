## Throttle an array

Write your own batch script, `/root/lab/slow.sbatch`, and submit it. Requirements: job name `lab-slow`, an array of tasks 1 to 4 where **at most 2 run at the same time**, and each task runs `sleep 20`.

Hint: the array syntax has a `%` throttle, for example `1-8%3`.
