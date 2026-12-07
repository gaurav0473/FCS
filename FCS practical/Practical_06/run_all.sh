#!/bin/bash
# Practical 06: Memory Management Inspection & Execution

echo "=== System Baseline Memory ==="
free -h
free -m -t
vmstat 1 3

echo -e "\n=== 1. Compiling & Running sbrk_demo ==="
gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

echo -e "\n=== 2. Compiling & Running malloc_demo ==="
gcc -Wall malloc_demo.c -o malloc_demo
./malloc_demo

echo -e "\n=== 3. Tracing System Calls (brk, mmap, munmap) ==="
strace -e trace=brk,mmap,munmap ./malloc_demo 2>&1 | tail -n 8

echo -e "\n=== 4. Compiling mem_demo ==="
gcc -Wall mem_demo.c -o mem_demo
echo "Compiled mem_demo successfully."