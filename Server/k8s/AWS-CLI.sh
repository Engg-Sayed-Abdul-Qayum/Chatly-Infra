#!/bin/bash

echo "This script is used to install AWS CLI on Ubuntu."

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "=================================================="
echo " 1. Install dependencies"
echo "=================================================="

log "Installing AWS CLI dependencies"

$SUDO apt-get update

$SUDO apt-get install -y \
    curl \
    unzip \
    ca-certificates

echo "=================================================="
echo " 2. Install AWS CLI"
echo "=================================================="

if command -v aws >/dev/null 2>&1; then

    warn "AWS CLI already installed"
    aws --version

else

    log "Downloading AWS CLI v2"

    TEMP_DIR=$(mktemp -d)
    trap 'rm -rf "$TEMP_DIR"' EXIT

    curl -fsSL \
        "https://awscli.amazonaws.com/awscli-exe-linux-${AWS_ARCH}.zip" \
        -o "$TEMP_DIR/awscliv2.zip"

    unzip -q "$TEMP_DIR/awscliv2.zip" \
        -d "$TEMP_DIR"

    log "Installing AWS CLI"

    $SUDO "$TEMP_DIR/aws/install"

fi

echo "=================================================="
echo " 3. Verification"
echo "=================================================="

log "Verifying AWS CLI installation"

aws --version

log "AWS CLI installation completed"

echo "=================================================="
echo " 4. KIND and kubernetes Installation"
echo "=================================================="

bash "$SCRIPT_DIR/Kind.sh"