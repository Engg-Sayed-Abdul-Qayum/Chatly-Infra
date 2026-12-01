#!/bin/bash

# This script is used to install Docker on Ubuntu and Adding Ubuntu User to Docker Group.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ==================================================
# 1. Docker Required Packages
# ==================================================

echo "Installing Docker dependencies..."

apt-get update
apt-get install -y ca-certificates curl

# ==================================================
# 2. Docker Repository Configuration
# ==================================================

install -m 0755 -d /etc/apt/keyrings

curl -fsSL \
https://download.docker.com/linux/ubuntu/gpg \
-o /etc/apt/keyrings/docker.asc

chmod a+r /etc/apt/keyrings/docker.asc

# ==================================================
# 3. Docker Repository Addition
# ==================================================

. /etc/os-release

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu ${UBUNTU_CODENAME:-$VERSION_CODENAME} stable" \
> /etc/apt/sources.list.d/docker.list

# ==================================================
# 4. Docker Installation
# ==================================================

apt-get update

apt-get install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin

# ==================================================
# 5. Docker Service Configuration
# ==================================================

systemctl enable --now docker

# ==================================================
# 6. Add Ubuntu User to Docker Group
# ==================================================

groupadd -f docker

usermod -aG docker ubuntu

# ==================================================
# 7. Docker Installation Verification
# ==================================================

docker --version
docker compose version

systemctl is-active docker

id ubuntu

echo "Docker installation completed."

# ==================================================
# 8. Jenkins and Docker Integration
# ==================================================

bash "$SCRIPT_DIR/Jenkins-Docker.sh"