# This Script is used to Group Jenkins nad Docker inside the Server only.

#!/bin/bash

# Check Docker service
sudo systemctl status docker

# Check whether Jenkins user exists
id jenkins

# Add Jenkins user to Docker group
sudo usermod -aG docker jenkins

# Restart Jenkins
sudo systemctl restart jenkins

# Restart Docker
sudo systemctl restart docker

# Verify Docker access for Jenkins
sudo -u jenkins -H docker version

# ------------------------------------------------------------------------------------
# 2. Added Jenkins user to Docker group and Now Installing Node.js inside the Server
# ------------------------------------------------------------------------------------

./Node.sh 