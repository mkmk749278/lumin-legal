#!/usr/bin/env bash
# Runs after the Pages build. Fails if a linked page was not built, then adds
# the .md files beside the pages so links to /privacy.md keep working.
set -euo pipefail
site="${1:?usage: finish_site.sh <built-site-dir>}"

for name in index privacy terms risk delete-account; do
  if ! grep -q "<h1" "$site/$name.html"; then
    echo "::error::$name.html was not built: the app or Google Play links to /$name"
    exit 1
  fi
  sudo cp "$name.md" "$site/$name.md"
done
echo "All linked pages are built."
