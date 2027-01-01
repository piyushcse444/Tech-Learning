#!/usr/bin/env bash
# Restores ONLY Lab B to its planted baseline. Lab A and other state preserved.
set -euo pipefail
docker exec linux-lab /usr/local/sbin/provision-lab-b.sh
echo "Lab B restored (Lab A untouched)."