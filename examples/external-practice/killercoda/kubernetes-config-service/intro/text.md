A one-node Kubernetes cluster is starting. The setup creates the namespace `lab` and a partly written deployment manifest at `/root/lab/web.yaml`. Everything you create stays in the `lab` namespace.

You will create a ConfigMap, finish the deployment with a readiness probe, and expose it with a service that you test from inside the cluster. Images come from Docker Hub (`nginx:1.27-alpine`, `busybox:1.36`).

Time: about 30 minutes.
