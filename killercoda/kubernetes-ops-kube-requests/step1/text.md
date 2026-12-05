# Set CPU and memory requests

Give the Deployment `web` a CPU request of 100 millicores and a memory request of 64 mebibytes. Do not set limits.

Then read the requests back from the Deployment's Pod template with a JSONPath expression and save the JSON object that kubectl prints into `/root/lab/result.txt`.

Press **Check** when you are done.
