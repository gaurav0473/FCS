#!/bin/bash
# Practical 07: Version Control Basics - Fundamental Git Operations

echo "=== Step 1: Git Configuration ==="
git --version
git config --global user.name "Gaurav"
git config --global user.email "gaurav@users.noreply.github.com"
git config --global init.defaultBranch main
git config --list | grep -E 'user|init'

echo -e "\n=== Step 2: Repository Initialization ==="
mkdir -p ~/git_demo
cd ~/git_demo
git init
ls -a

echo -e "\n=== Step 3: File Creation & Status Check ==="
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

echo -e "\n=== Step 4: Staging Changes ==="
git add README.md
git status -s
git add .
git status

echo -e "\n=== Step 5: Committing Changes ==="
git commit -m "Initial commit: Add README.md and app.js"
git status

echo -e "\n=== Step 6: Modifying Files & Reviewing Diff ==="
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

echo -e "\n=== Step 7: Inspecting Commit History ==="
git log
git log --oneline
git log --stat
git log --oneline --graph
