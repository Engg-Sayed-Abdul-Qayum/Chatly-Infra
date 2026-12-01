#!/bin/bash

# This script integrates Jenkins with Docker.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ==================================================
# 1. Docker Service Verification
# ==================================================

systemctl is-active docker

# ==================================================
# 2. Jenkins User Verification
# ==================================================

id jenkins

# ==================================================
# 3. Add Jenkins User to Docker Group
# ==================================================

usermod -aG docker jenkins

# ==================================================
# 4. Restart Jenkins Service
# ==================================================

systemctl restart jenkins

# ==================================================
# 5. Jenkins Group Verification
# ==================================================

id jenkins

# ==================================================
# 6. Verify Docker Access for Jenkins
# ==================================================

runuser -u jenkins -- docker --version

runuser -u jenkins -- docker ps

# ==================================================
# 7. Verify Docker Access for Ubuntu
# ==================================================

runuser -u ubuntu -- docker ps

echo "Jenkins and Docker integration completed."

# ==================================================
# 8. AWS CLI Installation
# ==================================================

bash "$SCRIPT_DIR/AWS-CLI.sh"