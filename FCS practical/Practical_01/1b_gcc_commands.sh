#!/bin/bash
# Practical 1(b): GCC Compilation, Flags, and 4 Stages

# 1. Basic Compilation and execution
gcc hello.c
./a.out

# 2. Compile with warnings and custom binary name
gcc -Wall hello.c -o hello
./hello
echo "Exit status: $?"

# 3. Four stages of compilation
gcc -E hello.c -o hello.i
gcc -S hello.c -o hello.s
gcc -c hello.c -o hello.o
gcc hello.o -o hello_linked

# Verification
ls -l hello*
wc -l hello.i hello.s
./hello_linked