# This Script is used to Install Docker inside the Server only.

#!/bin/bash

# ---------------------------------------------------------------------------
# 1. Docker Engine (official Docker apt repository)
# ---------------------------------------------------------------------------
if command -v docker >/dev/null 2>&1; then
  warn "Docker already installed: $(docker --version) - skipping install"
else
  log "Installing Docker Engine"

  # Remove conflicting/unofficial packages if present
  for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do
    $SUDO apt-get remove -y "$pkg" >/dev/null 2>&1 || true
  done

  $SUDO install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
    | $SUDO gpg --dearmor --yes -o /etc/apt/keyrings/docker.gpg
  $SUDO chmod a+r /etc/apt/keyrings/docker.gpg

  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu ${UBUNTU_CODENAME:-$VERSION_CODENAME} stable" \
    | $SUDO tee /etc/apt/sources.list.d/docker.list >/dev/null

  $SUDO apt-get update -y
  $SUDO apt-get install -y docker-ce docker-ce-cli containerd.io \
    docker-buildx-plugin docker-compose-plugin
fi 

log "Enabling and starting Docker"
$SUDO systemctl enable --now docker

# Allow the non-root user to run docker without sudo
if ! id -nG "$TARGET_USER" | grep -qw docker; then
  log "Adding '${TARGET_USER}' to the docker group"
  $SUDO usermod -aG docker "$TARGET_USER"
  NEED_RELOGIN=true
else
  NEED_RELOGIN=false
fi

# ---------------------------------------------------------------------------
# 2. Verify
# ---------------------------------------------------------------------------
log "Installed versions"
sudo docker --version

# --------------------------------------------------------------------------
# 3. Docker Final Check
# --------------------------------------------------------------------------
sudo systemctl enable --now docker
sudo usermod -aG docker ubuntu
newgrp docker

# --------------------------------------------------------------------------
# 4. Docker Installation is done now adding Jenkins user to Docker group
# --------------------------------------------------------------------------

./Jenkins-Docker.sh