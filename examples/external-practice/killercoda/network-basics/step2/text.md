## Resolve a name

Make the name `lab.test` resolve to `127.0.0.1` by adding a line to `/etc/hosts`. Check it with `getent hosts lab.test`.

Then fetch `http://lab.test:8081/hello.txt` with `curl` and save the response to `/root/lab/answers/hello.txt`.
