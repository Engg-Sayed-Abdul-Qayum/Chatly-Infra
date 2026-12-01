#!/bin/bash

echo "This script installs Node.js and verifies server setup."

set -euo pipefail

echo "=================================================="
echo " 1. Node.js Required Packages"
echo "=================================================="

apt-get update
apt-get install -y curl ca-certificates

echo "=================================================="
echo " 2. Node.js Repository Configuration"
echo "=================================================="

curl -fsSL https://deb.nodesource.com/setup_24.x \
-o /tmp/nodesource_setup.sh

bash /tmp/nodesource_setup.sh

rm -f /tmp/nodesource_setup.sh

echo "=================================================="
echo " 3. Node.js Installation"
echo "=================================================="

apt-get install -y nodejs

echo "=================================================="
echo " 4. Node.js Installation Verification"
echo "=================================================="

node --version
npm --version

echo "=================================================="
echo " 5. Verify Node.js Access for Jenkins"
echo "=================================================="

runuser -u jenkins -- node --version
runuser -u jenkins -- npm --version

echo "=================================================="
echo " 6. Complete Server Verification"
echo "=================================================="

echo "=========================================="
echo "       SERVER INSTALLATION SUMMARY"
echo "=========================================="

echo "Java:"
java -version

echo "Jenkins:"
systemctl is-active jenkins

echo "Docker:"
docker --version

echo "Docker Compose:"
docker compose version

echo "Node.js:"
node --version

echo "NPM:"
npm --version

echo "AWS CLI:"
aws --version

echo "Kind:"
kind version

echo "Kubectl:"
kubectl version --client

echo "=================================================="
echo " 7. Jenkins Initial Administrator Password"
echo "=================================================="

JENKINS_PASSWORD="/var/lib/jenkins/secrets/initialAdminPassword"

echo "=========================================="
echo "         JENKINS LOGIN DETAILS"
echo "=========================================="

echo "Jenkins Port: 8080"
echo "Jenkins URL: http://<SERVER-PUBLIC-IP>:8080"
echo "Password Path: $JENKINS_PASSWORD"

# Wait for Jenkins to generate its initial password.

for ((i=0; i<30; i++)); do
    [[ -s "$JENKINS_PASSWORD" ]] && break
    sleep 2
done

if [[ -s "$JENKINS_PASSWORD" ]]; then
    echo "To retrieve your Jenkins password, run:"
    echo "sudo cat $JENKINS_PASSWORD"
else
    echo "Initial password is not available yet."
    echo "Check whether Jenkins was previously configured."
fi

echo "=========================================="
echo "    SERVER SETUP COMPLETED SUCCESSFULLY"
echo "=========================================="

echo "You can now access Jenkins using :"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword