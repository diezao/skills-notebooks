A synthetic web server log is at `/root/lab/access.log`. Each line has: timestamp, client, method, path, status, bytes.

```text
2026-01-05T10:00:03Z 10.0.0.7 GET /api/items 503 120
```

You will write a small script that counts server errors (status 500 to 599), make it report problems through exit codes, and rank the paths with the most errors. The checks run your script on other log files too, so do not hard-code the answer.

Time: about 25 minutes.
