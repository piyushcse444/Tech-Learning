#!/usr/bin/env bash
# Recreates linux-lab from the base image = rollback to the planted baseline.
# Learner-made changes inside the container are discarded.
set -euo pipefail
docker rm -f linux-lab >/dev/null 2>&1 || true
docker run -d --name linux-lab --restart unless-stopped linux-lab:base >/dev/null
docker exec linux-lab sleep 1
echo "linux-lab recreated from linux-lab:base (baseline restored)."