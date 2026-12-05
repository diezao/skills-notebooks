#!/bin/bash
echo "Preparing your lab files..."
while [ ! -f /root/lab/.ready ]; do sleep 1; done
echo "Ready. Your lab folder is /root/lab"
