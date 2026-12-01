#!/bin/bash

# This script is used to set the Ubuntu user password.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ==================================================
# 1. Ubuntu User Verification
# ==================================================

if ! id ubuntu >/dev/null 2>&1; then
    echo "Ubuntu user does not exist."
    exit 1
fi

# ==================================================
# 2. Ubuntu Password Configuration
# ==================================================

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

# ==================================================
# 3. Ubuntu Sudo Group Configuration
# ==================================================

usermod -aG sudo ubuntu

# ==================================================
# 4. Ubuntu User Verification
# ==================================================

id ubuntu

# ==================================================
# 5. Docker Installation
# ==================================================

bash "$SCRIPT_DIR/Docker.sh"