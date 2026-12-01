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

read -rsp "Enter new Ubuntu password: " PASSWORD
echo

read -rsp "Confirm Ubuntu password: " CONFIRM_PASSWORD
echo

if [[ -z "$PASSWORD" || "$PASSWORD" != "$CONFIRM_PASSWORD" ]]; then
    echo "Passwords are empty or do not match."
    exit 1
fi

printf 'ubuntu:%s\n' "$PASSWORD" | chpasswd

unset PASSWORD CONFIRM_PASSWORD

echo "Ubuntu password configured successfully."

echo "=================================================="
echo " 3. Ubuntu Sudo Group Configuration"
echo "=================================================="

usermod -aG sudo ubuntu

echo "=================================================="
echo " 4. Ubuntu User Verification"
echo "=================================================="

id ubuntu

echo "=================================================="
echo " 5. Docker Installation"
echo "=================================================="

bash "$SCRIPT_DIR/Docker.sh"