#!/bin/bash
# Practical 12: Virtualization Verification inside Oracle VirtualBox VM (Ubuntu-Lab)

echo "=== Practical 12: VirtualBox Guest OS Execution & Testing ==="

# Step 1: Current location check
echo -e "\n1. Current Directory:"
pwd

# Step 2: List current directory contents
echo -e "\n2. Directory Contents:"
ls

# Step 3: Create directory for virtualization lab
echo -e "\n3. Creating and navigating to 'lab':"
mkdir -p lab
cd lab
pwd

# Step 4: Create and view test file
echo -e "\n4. File Creation & Content Verification:"
echo "Virtualization Lab" > test.txt
cat test.txt

# Step 5: System and kernel verification
echo -e "\n5. Guest System Information:"
uname -a

# Step 6: Memory allocation check
echo -e "\n6. Guest Memory Status:"
free -h