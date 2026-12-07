#!/bin/bash
# Practical 08: Linux Command-Line Operations (Management, Navigation, Viewing, Help)

# Step 1: Environment navigation and inspection
echo "=== Step 1: Navigation & Listing ==="
pwd
ls
ls -l | head -n 5
ls -la | head -n 6
cd /tmp
pwd
cd ~
pwd

# Step 2: Directory and file creation
echo -e "\n=== Step 2: Creating Dirs & Files ==="
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

# Step 3: Copying, moving and renaming
echo -e "\n=== Step 3: File Operations ==="
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

# Step 4: Viewing file contents
echo -e "\n=== Step 4: Viewing Files ==="
cat notes/day1.txt
cat -n notes/day1.txt notes/day2_archived.txt
less /etc/services | head -n 4
head -n 5 /etc/passwd
tail -n 5 /etc/passwd

# Step 5: Command assistance and documentation
echo -e "\n=== Step 5: Help & Manuals ==="
whatis cp
whatis ls
cp --help | head -n 6
man mkdir | head -n 12
man -k "directory" | head -n 5

# Step 6: Safe removal
echo -e "\n=== Step 6: Safe Cleanup ==="
cd ~
rm -i ~/cli_lab/data/day1_backup.txt
rm ~/cli_lab/data/dataset1.csv
rmdir ~/cli_lab/data
rm -r -i ~/cli_lab
ls ~/cli_lab