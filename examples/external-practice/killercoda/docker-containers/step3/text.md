## Pass an environment variable

Run a container named `lab-job` from `busybox:1.36` with the environment variable `LAB_NAME=atlas` that prints `hello atlas` and exits. Do not use `--rm`, so you can read its logs afterwards (`docker logs lab-job`).

Hint: `sh -c 'echo "hello $LAB_NAME"'` needs careful quoting so the variable is expanded inside the container.
