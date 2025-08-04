#!/bin/bash

set -e

echo "[1/7] Updating package list..."
sudo apt update

echo "[2/7] Installing dependencies..."
sudo apt install -y ca-certificates curl gnupg lsb-release

echo "[3/7] Adding Docker GPG key..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | \
  sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo "[4/7] Adding Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/debian $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "[5/7] Updating apt and installing Docker..."
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "[6/7] Adding user '$USER' to docker group..."
sudo usermod -aG docker "$USER"

echo "[7/7] Verifying installation..."
docker --version && echo "Docker successfully installed!" || echo "Docker installation failed."

echo "Note: Please restart your terminal or run 'newgrp docker' to use docker without sudo."