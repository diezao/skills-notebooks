## Create a ConfigMap

In the namespace `lab`, create a ConfigMap named `web-config` with one key, `message`, and any non-empty text as its value. The deployment will serve it as `/message.txt`.

Hint: `kubectl -n lab create configmap web-config --from-literal=...`
