#!/bin/bash

# This script is used to install Jenkins on Ubuntu.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ==================================================
# 1. Root Permission Verification
# ==================================================

if [[ $EUID -ne 0 ]]; then
    echo "Please execute using sudo bash Jenkins.sh"
    exit 1
fi

# ==================================================
# 2. Jenkins Required Packages
# ==================================================

echo "Installing required packages..."

apt-get update
apt-get install -y fontconfig openjdk-21-jre curl ca-certificates

java -version

# ==================================================
# 3. Jenkins Repository Configuration
# ==================================================

echo "Configuring Jenkins repository..."

install -d -m 0755 /etc/apt/keyrings

curl -fsSL \
https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
-o /etc/apt/keyrings/jenkins-keyring.asc

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
> /etc/apt/sources.list.d/jenkins.list

# ==================================================
# 4. Jenkins Installation
# ==================================================

apt-get update
apt-get install -y jenkins

# ==================================================
# 5. Jenkins Service Configuration
# ==================================================

systemctl enable --now jenkins

# ==================================================
# 6. Jenkins Installation Verification
# ==================================================

systemctl is-active jenkins

echo "Jenkins installation completed."

# ==================================================
# 7. Ubuntu Password Configuration
# ==================================================

bash "$SCRIPT_DIR/Ubuntu.sh"