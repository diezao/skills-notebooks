echo "Preparing the lab. This can take a moment..."
while [ ! -f /tmp/skills-lab-ready ]; do sleep 1; done
echo "Ready. Your files are in /root/lab."
