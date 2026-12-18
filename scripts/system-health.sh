#!/bin/bash
# Problem Statement 2 - Task 1: System Health Monitoring Script
# Usage: bash scripts/system-health.sh [cpu_threshold] [mem_threshold] [disk_threshold]
set -u
CPU_T=${1:-80}; MEM_T=${2:-80}; DISK_T=${3:-80}

cpu=$(top -bn1 | awk '/Cpu\(s\)/ {print 100-$8}' | cut -d. -f1)
mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
disk=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
procs=$(ps aux --sort=-%cpu | head -6)

echo "=== System Health $(date) ==="
echo "CPU usage: ${cpu}% (threshold ${CPU_T}%)"
echo "Memory usage: ${mem}% (threshold ${MEM_T}%)"
echo "Disk usage (/): ${disk}% (threshold ${DISK_T}%)"
echo; echo "Top processes:"; echo "$procs"

[ "${cpu:-0}" -gt "$CPU_T" ] && echo "ALERT: CPU above threshold"
[ "${mem:-0}" -gt "$MEM_T" ] && echo "ALERT: Memory above threshold"
[ "${disk:-0}" -gt "$DISK_T" ] && echo "ALERT: Disk above threshold"
echo "Health check complete."
