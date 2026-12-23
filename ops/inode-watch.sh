#!/bin/sh
set -eu
cfg="${1:-mounts.yaml}"
printf '| Mount | Used | Free | Pct |\n| --- | --- | --- | --- |\n'
awk '/^[[:space:]]*-[[:space:]]+/ {sub(/^[[:space:]]*-[[:space:]]+/, ""); print}' "$cfg" | while IFS= read -r m; do
  df -Pi "$m" | awk 'NR==2 {printf "| %s | %s | %s | %s |\n", $6, $3, $4, $5}'
done