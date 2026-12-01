#!/bin/bash

echo "This script is used to install Jenkins on Ubuntu."

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo " Updating the Server"
echo "=================================================="

sudo apt-get update

echo "=================================================="
echo " 2. Jenkins Required Packages"
echo "=================================================="

echo "Installing required packages..."

sudo apt install fontconfig openjdk-21-jre
java -version

echo "=================================================="
echo " 4. Jenkins Installation"
echo "=================================================="

sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install jenkins -y

echo "=================================================="
echo " 5. Jenkins Service Configuration"
echo "=================================================="

sudo systemctl enable --now jenkins

echo "=================================================="
echo " 6. Jenkins Installation Verification"
echo "=================================================="

sudo systemctl is-active jenkins

echo "Jenkins installation completed."

echo "=================================================="
echo " 7. Ubuntu Password Configuration"
echo "=================================================="

./Ubuntu.sh