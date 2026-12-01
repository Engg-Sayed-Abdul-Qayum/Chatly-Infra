#!/bin/bash

echo "This script is used to install AWS CLI on Ubuntu."

echo "=================================================="
echo " 1. Install AWS CLI"
echo "=================================================="

if command -v aws >/dev/null 2>&1; then

    warn "AWS CLI already installed"
    aws --version

else

   sudo apt install -y awscli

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