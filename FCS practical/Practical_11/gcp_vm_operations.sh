#!/bin/bash
# Practical 11: Cloud-based Virtual Machine Operations (Google Cloud Compute Engine)

echo "=== Practical 11: GCP Ubuntu VM System & Administrative Verification ==="

# Step 1: Print current working directory
echo -e "\n1. Current Working Directory:"
pwd

# Step 2: List contents
echo -e "\n2. Directory Listing:"
ls

# Step 3 & 4: Create and enter directory
echo -e "\n3. Creating and navigating to 'cloudlab':"
mkdir -p cloudlab
cd cloudlab
pwd

# Step 5 & 6: Create and display file
echo -e "\n4. File Creation and Display:"
echo "Cloud Computing Lab" > test.txt
cat test.txt

# Step 7: Check current logged-in user
echo -e "\n5. Current User Identity:"
whoami

# Step 8: Memory statistics
echo -e "\n6. Memory Inspection:"
free -h

# Step 9: Disk space usage
echo -e "\n7. Disk Space (Root Filesystem):"
df -h /

# Step 10: System and kernel details
echo -e "\n8. Linux System Information:"
uname -a