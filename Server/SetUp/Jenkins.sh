# This Script is used to Install Jenkins inside the Server only.

#!/bin/bash

# ---------------------------------------------------------------------------
# 1. Jenkins packages
# ---------------------------------------------------------------------------
sudo apt update
sudo apt install fontconfig openjdk-21-jre -y
java -version

# ---------------------------------------------------------------------------
# 2. Jenkins Installation
# ---------------------------------------------------------------------------
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install jenkins -y

# ---------------------------------------------------------------------------
# 3. Jenkins Installation Key
# ---------------------------------------------------------------------------
sudo cat /var/lib/jenkins/secrets/initialAdminPassword

# --------------------------------------------------------------------------
# 4. Jenkins Installation Done Now Setting the Ubuntu User Password
# --------------------------------------------------------------------------

./ubuntu.sh 