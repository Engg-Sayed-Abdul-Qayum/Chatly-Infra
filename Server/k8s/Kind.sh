#!/bin/bash

echo "This script is used to install KIND and Kubernetes on Ubuntu."

set -euo pipefail

echo "=================================================="
echo " 1. Variables and functions"
echo "=================================================="

SUDO="sudo"
ARCH="$(dpkg --print-architecture)"
KIND_VERSION="${KIND_VERSION:-}"

log() {
    echo -e "\033[1;32m[INFO]\033[0m $*"
}

warn() {
    echo -e "\033[1;33m[WARNING]\033[0m $*"
}

echo "=================================================="
echo " 2. Base packages"
echo "=================================================="

log "Updating apt and installing prerequisites"

$SUDO apt-get update -y
$SUDO apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    apt-transport-https

echo "=================================================="
echo " 3. Docker verification"
echo "=================================================="

if ! command -v docker >/dev/null 2>&1; then
    warn "Docker is not installed. Install Docker before using KIND."
fi

echo "=================================================="
echo " 4. KIND (Kubernetes IN Docker)"
echo "=================================================="

if command -v kind >/dev/null 2>&1; then

    warn "KIND already installed: $(kind version)"
    warn "Skipping installation"

else

    log "Installing KIND"

    if [ -z "$KIND_VERSION" ]; then

        KIND_VERSION="$(curl -fsSL \
            https://api.github.com/repos/kubernetes-sigs/kind/releases/latest \
            | grep '"tag_name"' \
            | head -n1 \
            | cut -d '"' -f4 || true)"

        if [ -z "$KIND_VERSION" ]; then
            KIND_VERSION="v0.30.0"
            warn "Using fallback version: $KIND_VERSION"
        fi

    fi

    log "KIND Version: $KIND_VERSION"
    log "Architecture: $ARCH"

    curl -fsSL -o /tmp/kind \
        "https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-${ARCH}"

    $SUDO install -o root -g root -m 0755 \
        /tmp/kind /usr/local/bin/kind

    rm -f /tmp/kind

fi

echo "=================================================="
echo " 5. Installation verification"
echo "=================================================="

log "KIND installation completed successfully"
echo "KIND Version : $(kind version)"
echo "KIND Path    : $(command -v kind)"
echo "Architecture : $ARCH"

echo "=================================================="
echo " 6. kubectl Installation"
echo "=================================================="

if command -v kubectl >/dev/null 2>&1; then

    warn "kubectl is already installed."
    warn "Skipping installation."

else

    log "Installing kubectl"

    KUBECTL_VERSION="$(curl -fsSL \
        https://dl.k8s.io/release/stable.txt)"

    curl -fsSL -o /tmp/kubectl \
        "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${ARCH}/kubectl"

    $SUDO install -o root -g root -m 0755 \
        /tmp/kubectl /usr/local/bin/kubectl

    rm -f /tmp/kubectl

fi

echo "=================================================="
echo " 7. kubectl Installation Verification"
echo "=================================================="

echo "=================================================="
log "kubectl installation completed successfully"

kubectl version --client
echo "kubectl Path : $(command -v kubectl)"

echo "=================================================="

echo "=================================================="
echo " 8. Node.js Installation"
echo "=================================================="

bash "$SCRIPT_DIR/NodeJs.sh"