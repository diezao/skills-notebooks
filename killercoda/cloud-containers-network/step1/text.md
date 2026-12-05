# Connect two containers by name

Build this small setup:

1. Create a user-defined network called `labnet`.
2. Start a detached container named `web` from `nginx:1.27-alpine` on that network.
3. Start a second, throw-away container on the same network from `curlimages/curl:8.10.1` that requests the page at `http://web` (the server's name, not an IP address) and prints only the HTTP status code.

Save the status code into `/root/lab/result.txt`. Leave `web` and `labnet` running until Skills Lab has your answer.

Press **Check** when you are done.
