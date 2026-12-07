#!/bin/bash
# Practical 1(a): Verification of Linux Installation
echo "=== System Release Details ==="
lsb_release -a

echo -e "\n=== Kernel Version ==="
uname -r

echo -e "\n=== Current User ==="
whoami