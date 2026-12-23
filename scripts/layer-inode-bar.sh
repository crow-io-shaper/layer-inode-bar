#!/usr/bin/env sh
set -eu
cfg="${1:-watch.toml}"
out="${2:-inodes.txt}"
tmp="$(mktemp "${out}.XXXXXX")"
mount_pt="$(awk -F'"' '/^path/ {print $2; exit}' "$cfg")"
pct="$(df -Pi "${mount_pt:-/}" | awk 'NR==2 {gsub("%","",$5); print $5}')"
bars="$(awk -v n="$pct" 'BEGIN {for(i=0;i<int(n/5);i++) printf "#"}')"
printf "%-16s [%-20s] %3d%%\n" "${mount_pt:-/}" "$bars" "$pct" > "$tmp"
mv "$tmp" "$out"