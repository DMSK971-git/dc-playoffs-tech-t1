#!/usr/bin/env bash
set -euo pipefail

output="$(mktemp -d "${TMPDIR:-/tmp}/tech-t1-pages.XXXXXX")"
install -D -m 0644 sites/index.html "$output/index.html"
install -D -m 0644 sites/activaction-org/index.html "$output/activaction-org/index.html"
install -D -m 0644 sites/activaction-org/ateliers/index.html "$output/activaction-org/ateliers/index.html"
install -D -m 0644 sites/activaction-co/index.html "$output/activaction-co/index.html"
install -D -m 0644 co-explo/index.html "$output/co-explo/index.html"
install -D -m 0644 activaction-pilot/index.html "$output/activaction-pilot/index.html"
touch "$output/.nojekyll"
printf '%s\n' "$output"
