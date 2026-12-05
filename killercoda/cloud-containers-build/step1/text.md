# Write a Dockerfile, build, run

In `/root/lab/img`{{exec}} write a `Dockerfile` of three instructions:

- start from `alpine:3.20`;
- copy `msg.txt` to `/msg.txt` inside the image;
- make the default command print that file.

Build the image with the tag `lab:1`, run it as a throw-away container, and save what the container prints into `/root/lab/result.txt`.

Press **Check** when you are done.
