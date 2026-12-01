#!/bin/bash

# This script is used to install AWS CLI on Ubuntu.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

# ---------------------------------------------------------------------------
# 1. Install dependencies
# ---------------------------------------------------------------------------

log "Installing AWS CLI dependencies"

$SUDO apt-get update

$SUDO apt-get install -y \
    curl \
    unzip \
    ca-certificates

# ---------------------------------------------------------------------------
# 2. Install AWS CLI
# ---------------------------------------------------------------------------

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

# ---------------------------------------------------------------------------
# 3. Verification
# ---------------------------------------------------------------------------

log "Verifying AWS CLI installation"

aws --version

log "AWS CLI installation completed"

# ==================================================
# 4. KIND and kubernetes Installation
# ==================================================

bash "$SCRIPT_DIR/NodeJs.sh"