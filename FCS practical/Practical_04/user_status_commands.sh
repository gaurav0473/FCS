#!/bin/bash
# Practical 04: Basic and User Status Commands

# Step 1: User identity and session management
echo "=== Step 1: User Identity & Terminal ==="
whoami
id
id -un
id -u
id -g
id -G
who -H
tty

# Step 2: Privilege escalation (sudo checks)
echo -e "\n=== Step 2: Privilege Escalation ==="
sudo whoami
sudo -u root id
sudo -l
sudo -k

# Step 3: System telemetry and environment
echo -e "\n=== Step 3: System Telemetry ==="
uname -a
uname -s
uname -r
uname -m
uptime
uptime -p
free -h
hostname
hostname -i
date
date -u
cal
cal -3

# Step 4: Help and navigation aids
echo -e "\n=== Step 4: Help & History Inspection ==="
man -f ls
man -k "copy files" | head -n 4
help cd | head -n 5
help -d echo
history 5