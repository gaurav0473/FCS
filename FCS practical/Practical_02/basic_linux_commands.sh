#!/bin/bash
# Practical 02: Basic Commands of Linux OS

# Step 1: Directory creation and navigation
echo "=== Step 1: Navigation ==="
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab
pwd
ls -lah /var/log | head -n 6
cd -
cd ~/linux_lab

# Step 2: File creation and manipulation
echo -e "\n=== Step 2: File Creation & Manipulation ==="
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
ls -R

# Step 3: Viewing file contents
echo -e "\n=== Step 3: File Viewing ==="
cat -n primary.txt
cat -E primary.txt
less -N /etc/passwd | head -n 5

# Step 4: Command and documentation lookup
echo -e "\n=== Step 4: Command Lookup ==="
whereis ls
whereis -b gcc
whatis cat
whatis less
whatis cp mv rm

# Step 5: Safe directory cleanup
echo -e "\n=== Step 5: Cleanup ==="
cd ~
rm -r -i ~/linux_lab