#!/bin/bash

echo "This script is used to set the Ubuntu user password."

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo " 1. Ubuntu User Verification"
echo "=================================================="

if ! id ubuntu >/dev/null 2>&1; then
    echo "Ubuntu user does not exist."
    exit 1
fi

echo "=================================================="
echo " 2. Ubuntu Password Configuration"
echo "=================================================="

echo "Configuring Ubuntu user password..."

echo 'ubuntu:123' | sudo chpasswd

echo "Ubuntu password configured successfully."

echo "=================================================="
echo " 3. Ubuntu Sudo Group Configuration"
echo "=================================================="

sudo usermod -aG sudo ubuntu

echo "=================================================="
echo " 4. Ubuntu User Verification"
echo "=================================================="

id ubuntu

echo "=================================================="
echo " 5. Automatic Root Privilege Configuration"
echo "=================================================="

if [[ "$EUID" -ne 0 ]]; then
    exec sudo bash "$0" "$@"
fi

echo "=================================================="
echo " 5. Docker Installation"
echo "=================================================="

./Docker.sh