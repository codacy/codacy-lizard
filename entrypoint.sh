#!/bin/sh
max_ram=$(cat /sys/fs/cgroup/memory.max 2>/dev/null || cat /sys/fs/cgroup/memory/memory.limit_in_bytes 2>/dev/null)
heap_flag=
case "$max_ram" in
  ''|max) ;;
  *)
    max_ram=$((max_ram / 1024 / 1024))
    old_space_size=$((max_ram - 356))
    [ "$old_space_size" -gt 0 ] && heap_flag="--max-old-space-size=$old_space_size"
    ;;
esac

exec node $heap_flag --max-semi-space-size=32 --optimize_for_size --gc_interval=100 --v8-pool-size=0 --use-largepages=silent /dist/src/index.js 
