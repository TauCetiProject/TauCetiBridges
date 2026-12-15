#!/usr/bin/env bash
# The trust-extract for a Lean toolchain: the newest release of EXTRACTOR_REPO in the series EXTRACTOR_SERIES for it
# (LeanTrustBuilders/extractor, 0.20: structure bridges in bridge-export and bridge.restored/2, bridge-export in
# linear time), unpacked under DIR. Prints the path of the binary. Build and Follow take the same one. Its hashes
# are those of the site's extractor (CBirkbeck/extractor 0.18.3, data/settings.json `extractor` there): compared
# on 2026-12-14 on the extractor's fixture and on slices of Mathlib a7bad5a, every hash of every declaration the
# same, so a carry's hashes here and in the site's dataset agree.
#
#   scripts/extractor.sh <lean-toolchain text, or a version> <DIR>      (GH_TOKEN set)
set -euo pipefail
repo=${EXTRACTOR_REPO:-LeanTrustBuilders/extractor}; series=${EXTRACTOR_SERIES:-0.20}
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
