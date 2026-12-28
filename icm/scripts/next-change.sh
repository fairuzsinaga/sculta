#!/usr/bin/env bash
# Create the next work folder, notes/changes/NNN-slug/, with a brief from the template.
# Usage: bash icm/scripts/next-change.sh <slug> [--dry-run]
set -euo pipefail

usage() {
  echo "Usage: bash icm/scripts/next-change.sh <slug> [--dry-run]" >&2
  echo "       slug: lowercase letters, digits and hyphens, e.g. fix-shell-rim" >&2
  exit 2
}

slug="${1:-}"
mode="${2:-}"
[[ "$slug" =~ ^[a-z0-9][a-z0-9-]*$ ]] || usage
[[ -z "$mode" || "$mode" == "--dry-run" ]] || usage

root="$(cd "$(dirname "$0")/../.." && pwd)"
work="$root/notes/changes"
template="$root/icm/knowledge/templates/brief.md"

last=0
for dir in "$work"/[0-9][0-9][0-9]-*/; do
  [[ -d "$dir" ]] || continue
  name="$(basename "$dir")"
  number=$((10#${name:0:3}))
  if (( number > last )); then last=$number; fi
  if [[ "${name:4}" == "$slug" ]]; then
    echo "ERR: slug already used by notes/changes/$name" >&2
    exit 1
  fi
done

id="$(printf '%03d' $((last + 1)))-$slug"
if [[ "$mode" == "--dry-run" ]]; then
  echo "DRY-RUN: would create notes/changes/$id/00-brief.md"
  exit 0
fi

mkdir -p "$work/$id"
sed -e "s|<NNN-slug>|$id|g" -e "s|<YYYY-MM-DD>|$(date +%F)|g" "$template" > "$work/$id/00-brief.md"
echo "OK: created notes/changes/$id/00-brief.md"
