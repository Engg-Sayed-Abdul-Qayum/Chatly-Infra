#!/bin/bash

echo "This script is used to install Docker on Ubuntu and Adding Ubuntu User to Docker Group."

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo " 1. Docker Required Packages"
echo "=================================================="

echo "Installing Docker dependencies..."

apt-get update
apt-get install -y ca-certificates curl

echo "=================================================="
echo " 2. Docker Repository Configuration"
echo "=================================================="

install -m 0755 -d /etc/apt/keyrings

curl -fsSL \
https://download.docker.com/linux/ubuntu/gpg \
-o /etc/apt/keyrings/docker.asc

chmod a+r /etc/apt/keyrings/docker.asc

echo "=================================================="
echo " 3. Docker Repository Addition"
echo "=================================================="

. /etc/os-release

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu ${UBUNTU_CODENAME:-$VERSION_CODENAME} stable" \
> /etc/apt/sources.list.d/docker.list

echo "=================================================="
echo " 4. Docker Installation"
echo "=================================================="   

apt-get update

apt-get install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin

echo "=================================================="
echo " 5. Docker Service Configuration"
echo "=================================================="

systemctl enable --now docker

echo "=================================================="
echo " 6. Add Ubuntu User to Docker Group"
echo "=================================================="

groupadd -f docker

usermod -aG docker ubuntu

echo "=================================================="
echo " 7. Docker Installation Verification"
echo "=================================================="

docker --version
docker compose version

systemctl is-active docker

id ubuntu

echo "Docker installation completed."

echo "=================================================="
echo " 8. Jenkins and Docker Integration"
echo "=================================================="

bash "$SCRIPT_DIR/Jenkins-Docker.sh"