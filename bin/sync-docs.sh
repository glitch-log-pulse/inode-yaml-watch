#!/usr/bin/env bash
# inode-yaml-watch (glitch-log-pulse): Local scratchpad and small experiments.
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
