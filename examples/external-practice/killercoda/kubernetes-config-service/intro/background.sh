#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB"
for _ in $(seq 1 120); do kubectl get nodes >/dev/null 2>&1 && break; sleep 2; done
kubectl wait --for=condition=Ready node --all --timeout=180s >/dev/null
kubectl create namespace lab >/dev/null 2>&1 || true
cat > "$LAB/web.yaml" <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: lab
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          ports:
            - containerPort: 80
          # TODO: add a readinessProbe that does an HTTP GET on path / port 80
          volumeMounts:
            - name: config
              mountPath: /usr/share/nginx/html/message.txt
              subPath: message
      volumes:
        - name: config
          configMap:
            name: web-config
EOF
touch /tmp/skills-lab-ready
