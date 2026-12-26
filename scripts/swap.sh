#!/usr/bin/env bash
# Swap on both of the runner's disks, for the steps that need more than its 15 GB of memory: the extraction (run 2,
# 2026-12-08, had 14.8 GB of memory and 13.8 GB of swap in use while the parts were merged) and the bridges of a
# bump (Lean rebuilds the whole cone next to Mathlib). Up to 40 GB on each filesystem, leaving 6 GB on a separate
# /mnt disk and RESERVE GB (default 20) on the root disk for what the job writes; less than 8 GB to spare gets none.
# On today's runners /mnt is a directory of the root disk (one file: 28 GB of the 48 GB free after the build).
#
#   scripts/swap.sh [RESERVE]
set -u
keep=${1:-20}
n=0; seen=; root=$(df --output=source / | tail -1)
for where in /mnt /; do
  [ -d "$where" ] || continue
  fs=$(df --output=source "$where" | tail -1)
  case " $seen " in *" $fs "*) continue;; esac   # /mnt can be a directory of the root disk
  seen="$seen $fs"
  room=$(df --output=avail -BG "$where" | tail -1 | tr -dc 0-9)
  reserve=6; [ "$fs" = "$root" ] && reserve=$keep
  size=$(( ${room:-0} - reserve )); [ "$size" -gt 40 ] && size=40
  [ "$size" -ge 8 ] || { echo "only ${room}G free on $where ($fs): no swap there"; continue; }
  file="${where%/}/extract-$n.swap"; n=$((n + 1))
  sudo fallocate -l "${size}G" "$file" || sudo dd if=/dev/zero of="$file" bs=1M count=$((size * 1024)) status=none
  sudo chmod 600 "$file" && sudo mkswap -q "$file" && sudo swapon "$file" && echo "swap: ${size}G on $where ($fs)"
done
# Lean maps every olean it imports, and a part imports over 11,000 modules (three files each under the module
# system). At 262144 mappings, part 3 of the Build of 2026-12-26 13:53 (11,083 modules, no swap) failed on import
# with Lean naming this limit, and the review site's part 3 (11,364 modules) died the same way with 16 GB of swap
# free: past the limit mmap fails, and so does malloc.
sudo sysctl -q -w vm.max_map_count=2097152 || true
sysctl vm.max_map_count
free -h | sed -n 1,3p; df -h / /mnt 2>/dev/null | tail -n +2
