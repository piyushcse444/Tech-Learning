#!/usr/bin/env bash
# Commits the current container state as a named snapshot (VM-snapshot equivalent).
# Usage: ./snapshot.sh [tag]   (default tag: snap-YYYY-MM-DD)
set -euo pipefail
TAG="${1:-snap-$(date +%F)}"
docker commit linux-lab "linux-lab:${TAG}" >/dev/null
echo "Snapshot saved: linux-lab:${TAG}"
docker run --rm --name linux-lab-tmp linux-lab:"${TAG}" true 2>/dev/null || true
echo "Restore later with: docker tag linux-lab:${TAG} linux-lab:base && ./reset.sh"