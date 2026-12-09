## Finish and apply the deployment

Open `/root/lab/web.yaml` and replace the TODO with a `readinessProbe` that sends an HTTP GET to path `/` on port 80. Apply the file and wait until both replicas are ready (`kubectl -n lab rollout status deployment/web`).
