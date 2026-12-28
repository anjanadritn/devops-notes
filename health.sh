#!/bin/bash
echo "=== Health check: $(date) ==="

if systemctl is-active --quiet nginx; then
  echo "nginx: running"
else
  echo "nginx: DOWN"
fi

echo "Disk used: $(df -h / | awk 'NR==2 {print $5}')"
