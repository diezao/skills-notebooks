## Serve a folder

Start a detached container named `lab-web` from `busybox:1.36` that serves `/root/lab/site` with BusyBox's web server. Publish container port 80 on host port 8085 and mount the folder **read-only**.

The command inside the container is `httpd -f -p 80 -h /www`. Check with `curl localhost:8085/index.html`.
