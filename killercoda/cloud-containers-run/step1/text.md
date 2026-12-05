# Read a file from inside a container

Run the image `alpine:3.20` (use that exact tag, never `latest`) as a throw-away container that is removed when it exits. Inside it, print the file `/etc/alpine-release`, which holds the Alpine version.

Save the version that the container prints into `/root/lab/result.txt`.

Press **Check** when you are done.
