#!/bin/bash
# Practical 10: IaaS Demonstration - Google Compute Engine Shell Operations

echo "=== Practical 10: IaaS Virtual Machine Verification ==="

# Step 1: Print working directory
echo -e "\n1. Current Directory:"
pwd

# Step 2: List current contents
echo -e "\n2. Directory Contents:"
ls

# Step 3: Create directory for cloud lab
echo -e "\n3. Creating 'cloudlab' directory:"
mkdir -p cloudlab
cd cloudlab

# Step 4: Create and populate test file
echo -e "\n4. Creating 'test.txt':"
echo "Hello Cloud" > test.txt

# Step 5: Display file contents
echo -e "\n5. Reading 'test.txt':"
cat test.txt

# Step 6: Verify current path inside cloud lab
echo -e "\n6. Final Path:"
pwd