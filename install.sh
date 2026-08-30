#!/usr/bin/env bash
# Install every theme folder in this repo into bb's custom-theme directory.
set -euo pipefail

if ! command -v bb >/dev/null 2>&1; then
  echo "error: 'bb' CLI not found on PATH." >&2
  exit 1
fi

dest="$(bb theme dir)"
mkdir -p "$dest"

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for dir in "$repo"/*/; do
  [ -f "${dir}theme.css" ] || continue
  name="$(basename "$dir")"
  cp -R "$dir" "$dest/"
  echo "installed: $name -> $dest/$name"
done

echo
echo "Done. Activate one with:  bb theme set <name>"
echo "e.g.:  bb theme set meridian-streaks"
