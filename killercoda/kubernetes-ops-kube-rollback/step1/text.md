# Change the image, then undo it

1. Change the image of the Deployment `web` to `nginx:1.26-alpine` (you will need the name of its container) and wait for the rollout to finish.
2. Undo that rollout so the Deployment returns to its previous version, and wait for the rollout to finish again.
3. Read the image the Deployment's Pod template uses now with a JSONPath expression, and save it into `/root/lab/result.txt`.

Press **Check** when you are done.
