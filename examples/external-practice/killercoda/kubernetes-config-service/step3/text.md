## Expose it with a Service

Create a ClusterIP Service named `web` in `lab` that sends port 80 to the pods of the deployment. Confirm that it has two endpoints (`kubectl -n lab get endpoints web`), then fetch `/message.txt` through the service from a temporary pod:

```bash
kubectl -n lab run svc-check --rm -i --restart=Never --image=busybox:1.36 -- wget -qO- -T 5 http://web/message.txt
```
