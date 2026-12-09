## Submit a job array

Open `/root/lab/array.sbatch`. Complete the `--array=` line so that it runs tasks 1 to 6, then submit it with `sbatch`. Each task writes the square of its task number to `/root/lab/out/task_N.txt`.

Watch the queue with `squeue`; wait until the tasks finish.
