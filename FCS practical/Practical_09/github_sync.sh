#!/bin/bash
# Practical 09: GitHub Remote Repository Creation & Synchronization

# Step 1: Configure user identity
echo "=== Step 1: Git User Configuration ==="
git config --global user.name "Gaurav"
git config --global user.email "gaurav0473.becse26@chitkara.edu.in"
git config --global init.defaultBranch main

# Step 2: Initialize local repository & commit initial files
echo -e "\n=== Step 2: Local Repo Setup ==="
mkdir -p ~/github-sync-demo
cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main

# Step 3: Link to remote repository & verify
echo -e "\n=== Step 3: Link Remote ==="
git remote add origin https://github.com/gaurav/github-sync-demo.git
git remote -v

# Step 4: Push to GitHub remote
echo -e "\n=== Step 4: Push Upstream ==="
# git push -u origin main

# Step 5: Simulate cloning in secondary workspace
echo -e "\n=== Step 5: Secondary Workspace Clone & Push ==="
cd ~
git clone https://github.com/gaurav/github-sync-demo.git cloned_project
cd ~/cloned_project
git log --oneline
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
# git push

# Step 6: Pull updates into primary workspace
echo -e "\n=== Step 6: Pull into Primary Workspace ==="
cd ~/github-sync-demo
# git pull origin main
cat README.md
git log --oneline