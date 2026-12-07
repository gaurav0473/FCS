#!/bin/bash
# Practical 05: Process Management Automation & Tree Inspection

echo "=== 1. Compiling and Running fork_demo ==="
gcc -Wall fork_demo.c -o fork_demo
./fork_demo

echo -e "\n=== 2. Compiling and Running exec_demo ==="
gcc -Wall exec_demo.c -o exec_demo
./exec_demo

echo -e "\n=== 3. Compiling and Running wait_demo ==="
gcc -Wall wait_demo.c -o wait_demo
./wait_demo

echo -e "\n=== 4. Process Hierarchy Inspection ==="
sleep 30 &
ps -o pid,ppid,stat,cmd --forest
kill %1