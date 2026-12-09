## Read the listening sockets

Use `ss -ltn` to see which of ports 8081, 8082 and 8083 accepts connections on **all** interfaces (local address `0.0.0.0` or `*`), not only on `127.0.0.1`.

Write that port number to `/root/lab/answers/open-port.txt`.
