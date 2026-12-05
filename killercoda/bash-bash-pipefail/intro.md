# Bash: pipelines that fail quietly

**Goal.** Run the same failing pipeline twice, once with and once without pipefail, and compare the exit status.

A small script, `/root/lab/job.sh`, is already loaded. Its first pipeline stage always fails and its last stage always succeeds. It reads a variable called `MODE` that decides how the shell treats pipeline errors.

**How this scenario works**

1. Wait until the terminal says *Ready*. Your files are in `/root/lab`.
2. Read the task in step 1 and work it out in the terminal.
3. Press **Check** to test your work. It only checks this machine.
4. On the last page, copy your result back into Skills Lab. Skills Lab is the grader, not Killercoda.

All data here is synthetic. Do not type passwords, tokens or personal data into this terminal.
