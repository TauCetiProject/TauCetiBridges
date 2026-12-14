#!/usr/bin/env bash
# Runs a command with its memory kept below the runner's, so that the runner's own agent goes on answering GitHub.
# One part of the extraction has 12.7 to 13.2 GB resident and the merge 14.2 GB, on a runner of 15.6 GB: twice a
# job ended with `The hosted runner lost communication with the server` and no log (Build of 2026-12-11, 67 minutes
# into the extraction in one job, where its largest part runs; part 4 of the Build of #5, 2026-12-14, on a runner
# of its own). The command and what it starts go into a cgroup whose memory.high is the runner's memory less
# HEADROOM MB (default 4096): above it the kernel reclaims the command's pages, to the swap of scripts/swap.sh,
# and slows the command, instead of squeezing everything else. It is also what the kernel kills first should
# memory run out. Without a cgroup (no cgroup v2, no sudo) the command runs as before, with a warning.
#
#   scripts/guard.sh [HEADROOM] -- command...
set -u
headroom=4096
if [ "${1:-}" != "--" ]; then headroom=$1; shift; fi
shift
total=$(awk '/MemTotal/ {print int($2 / 1024)}' /proc/meminfo)
high=$(( total - headroom ))
cg=/sys/fs/cgroup/guard-$$
if [ "$high" -gt 1024 ] && sudo mkdir "$cg" 2>/dev/null \
    && echo "${high}M" | sudo tee "$cg/memory.high" > /dev/null \
    && echo $$ | sudo tee "$cg/cgroup.procs" > /dev/null; then
  echo "guard: memory.high ${high} MB of the runner's ${total} MB ($cg)"
else
  echo "::warning::guard: no memory limit could be set (cgroup $cg): the command runs without one"
fi
echo 800 > /proc/self/oom_score_adj 2>/dev/null || true
exec "$@"
