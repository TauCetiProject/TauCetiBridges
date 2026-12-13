#!/usr/bin/env bash
# The trust-extract the review site uses, for a Lean toolchain: the newest release of EXTRACTOR_REPO in the series
# EXTRACTOR_SERIES for it (the site's data/settings.json `extractor`: CBirkbeck/extractor, 0.18), unpacked under DIR.
# Prints the path of the binary. Build and Follow take the same one, so that the hashes Follow's cone compares, the
# dataset's, and the site's are one release's (bridge-gen's install_extractor takes the newest upstream release for
# each toolchain instead: 0.18.0 for Lean 4.37.0-rc1 and 0.19.0 for -rc2 on 2026-12-13).
#
#   scripts/extractor.sh <lean-toolchain text, or a version> <DIR>      (GH_TOKEN set)
set -euo pipefail
repo=${EXTRACTOR_REPO:-CBirkbeck/extractor}; series=${EXTRACTOR_SERIES:-0.18}
v=$(printf '%s' "$1" | sed 's/.*:v\{0,1\}//; s/^v//' | tr -d '[:space:]')
tag=$(gh release list -R "$repo" --limit 200 --json tagName \
  --jq ".[].tagName | select(startswith(\"v$series.\") and endswith(\"-lean-v$v\"))" | sort -V | tail -1)
[ -n "$tag" ] || { echo "::error::no $repo release of the $series series for Lean $v" >&2; exit 1; }
dir="$2/$tag"
if [ ! -x "$dir/trust-extract/trust-extract" ]; then
  mkdir -p "$dir"
  gh release download "$tag" -R "$repo" -p trust-extract-linux-x86_64.tar.gz -D "$dir" --clobber
  tar -xzf "$dir/trust-extract-linux-x86_64.tar.gz" -C "$dir"
fi
echo "$tag: $("$dir/trust-extract/trust-extract" version | head -1)" >&2
echo "$dir/trust-extract/trust-extract"
