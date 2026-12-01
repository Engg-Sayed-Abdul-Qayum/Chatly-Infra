#!/bin/bash

echo "This script is used to install Jenkins on Ubuntu."

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo " 1. Root Permission Verification"
echo "=================================================="

if [[ $EUID -ne 0 ]]; then
    echo "Please execute using sudo bash Jenkins.sh"
    exit 1
fi

echo "=================================================="
echo " 2. Jenkins Required Packages"
echo "=================================================="

echo "Installing required packages..."

apt-get update
apt-get install -y fontconfig openjdk-21-jre curl ca-certificates

java -version

echo "=================================================="
echo " 3. Jenkins Repository Configuration"
echo "=================================================="

echo "Configuring Jenkins repository..."

install -d -m 0755 /etc/apt/keyrings

curl -fsSL \
https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
-o /etc/apt/keyrings/jenkins-keyring.asc

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
> /etc/apt/sources.list.d/jenkins.list

echo "=================================================="
echo " 4. Jenkins Installation"
echo "=================================================="

apt-get update
apt-get install -y jenkins

echo "=================================================="
echo " 5. Jenkins Service Configuration"
echo "=================================================="

systemctl enable --now jenkins

echo "=================================================="
echo " 6. Jenkins Installation Verification"
echo "=================================================="

systemctl is-active jenkins

echo "Jenkins installation completed."

echo "=================================================="
echo " 7. Ubuntu Password Configuration"
echo "=================================================="

bash "$SCRIPT_DIR/Ubuntu.sh"