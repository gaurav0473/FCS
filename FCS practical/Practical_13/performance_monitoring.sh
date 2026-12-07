#!/bin/bash
# Practical 13: System Performance Monitoring (top, htop, vmstat, iostat, free)

echo "=== 1. Process & CPU Monitoring (top snapshot) ==="
top -b -n 1 | head -n 14

echo -e "\n=== 2. Interactive Monitor Verification (htop version) ==="
htop --version

echo -e "\n=== 3. Virtual Memory & I/O Telemetry (vmstat) ==="
# Standard report
vmstat
# Sample 4 times at 2-second intervals
vmstat 2 4

echo -e "\n=== 4. Disk Throughput & I/O (iostat) ==="
# Default report
iostat
# Sample 2 times at 2-second intervals
iostat 2 2

echo -e "\n=== 5. Memory Allocation & Swap Summary (free) ==="
free -h