# This Script is used to Install Node.js inside the Server only.

#!/bin/bash

# ---------------------------------------------------------------------------
# 1. Node packages
# ---------------------------------------------------------------------------
sudo apt install -y curl

curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -

# ---------------------------------------------------------------------------
# 2. Node Installation
# ---------------------------------------------------------------------------
sudo apt install -y nodejs

# ---------------------------------------------------------------------------
# 3. Node Version Verify
# ---------------------------------------------------------------------------
node --version
npm --version

# --------------------------------------------------------------------------
# 5. Node is Installed and Now Seeing Jenkins Installation Key
# --------------------------------------------------------------------------

sudo cat /var/lib/jenkins/secrets/initialAdminPassword 
