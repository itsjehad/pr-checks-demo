#!/usr/bin/env bash
set -euo pipefail

limit_mb=10
limit_bytes=$((limit_mb * 1024 * 1024))
report="large-files.txt"
list=$(mktemp)

git ls-files -z > "$list"
echo "Tracked files over ${limit_mb} MB:" > "$report"
found=0

while IFS= read -r -d '' file; do
  [ -f "$file" ] || continue
  bytes=$(wc -c < "$file")
  if (( bytes > limit_bytes )); then
    echo "- $file ($((bytes / 1024 / 1024)) MB)" >> "$report"
    found=1
  fi
done < "$list"

if (( found == 0 )); then
  echo "- none" >> "$report"
fi

cat "$report"
exit "$found"
