#!/bin/bash
# Practical 03: Directory-oriented Commands (pwd, cd, mkdir, rmdir)

# Step 1: Symbolic links and pwd -L vs pwd -P
echo "=== Step 1: Logical vs Physical Paths ==="
mkdir -p /tmp/real_dir
ln -s /tmp/real_dir ~/link_dir
cd ~/link_dir
echo "Logical Path (-L):"
pwd -L
echo "Physical Path (-P):"
pwd -P
cd ..
cd -
cd /
pwd
cd ~
pwd

# Step 2: Advanced mkdir with permissions (-m) and parents (-p)
echo -e "\n=== Step 2: Nested mkdir with Options ==="
mkdir -pm 755 app/build/logs/2026
ls -ld app app/build/logs/2026

mkdir -pv project/src/utils project/docs
ls -R project

# Step 3: Testing safe removal with rmdir
echo -e "\n=== Step 3: Directory Removal ==="
# Attempt removing non-empty directory (fails safely)
rmdir project

# Remove empty nested branches safely
rmdir -pv project/src/utils
rmdir -v project/docs

mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested
ls