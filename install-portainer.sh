#!/bin/bash

set -e

echo "[1/5] Creating Docker volume for Portainer..."
docker volume create portainer_data

echo "[2/5] Starting Portainer CE container..."
docker run -d \
  --name portainer \
  --restart=always \
  -p 9000:9000 \
  -p 8000:8000 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v portainer_data:/data \
  portainer/portainer-ce

echo "[3/5] Waiting for container to start..."
sleep 3

echo "[4/5] Checking if Portainer is running..."
docker ps | grep portainer && echo "Portainer started successfully!" || echo "Failed to start Portainer."

echo "[5/5] Open in your browser: http://localhost:9000 (or http://<server-IP>:9000)"