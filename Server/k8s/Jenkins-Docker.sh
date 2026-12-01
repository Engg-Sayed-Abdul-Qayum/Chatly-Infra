#!/bin/bash

echo "This script integrates Jenkins with Docker."

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo " 1. Docker Service Verification"
echo "=================================================="

systemctl is-active docker

echo "=================================================="
echo " 2. Jenkins User Verification"
echo "=================================================="

id jenkins

echo "=================================================="
echo " 3. Add Jenkins User to Docker Group"
echo "=================================================="

usermod -aG docker jenkins

echo "=================================================="
echo " 4. Restart Jenkins Service"
echo "=================================================="

systemctl restart jenkins

echo "=================================================="
echo " 5. Jenkins Group Verification"
echo "=================================================="

id jenkins

echo "=================================================="
echo " 6. Verify Docker Access for Jenkins"
echo "=================================================="

runuser -u jenkins -- docker --version

runuser -u jenkins -- docker ps

echo "=================================================="
echo " 7. Verify Docker Access for Ubuntu"
echo "=================================================="

runuser -u ubuntu -- docker ps

echo "Jenkins and Docker integration completed."

echo "=================================================="
echo " 8. AWS CLI Installation"
echo "=================================================="

bash "$SCRIPT_DIR/AWS-CLI.sh"