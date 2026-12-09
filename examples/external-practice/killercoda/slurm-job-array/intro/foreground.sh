echo "Installing and configuring a one-node Slurm (this takes 2 to 4 minutes)..."
while [ ! -f /tmp/skills-lab-ready ]; do sleep 2; done
sinfo
echo "Ready. Your files are in /root/lab."
