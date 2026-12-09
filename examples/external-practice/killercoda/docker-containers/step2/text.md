## Finish and build an image

Edit `/root/lab/build/Dockerfile`: replace the TODO line with a `CMD` that prints `/msg.txt`. Build the image from that directory with the tag `lab-hello:1`.

Check with `docker run --rm lab-hello:1`.
