Docker and Portainer Installation Scripts

This repository contains two bash scripts to automate the installation of Docker and Portainer CE on Debian-based Linux systems.

SCRIPTS

1. install-docker.sh

Automates the installation of Docker Engine and related components.

Features:
- Installs Docker CE, CLI, Containerd, and Docker Compose Plugin
- Adds the official Docker repository
- Configures proper permissions for the current user
- Verifies the installation

Usage:
chmod +x install-docker.sh
./install-docker.sh

Notes:
- Requires sudo/root privileges
- After installation, you need to either:
  - Restart your terminal session, or
  - Run 'newgrp docker' to apply group changes

2. install-portainer.sh

Automates the setup of Portainer CE (Community Edition) using Docker.

Features:
- Creates a dedicated Docker volume for Portainer data
- Runs Portainer as a container with proper restart policy
- Exposes Portainer on ports 9000 (web UI) and 8000 (edge agent)
- Verifies container status

Usage:
chmod +x install-portainer.sh
./install-portainer.sh

Access Portainer:
After installation, access the web UI at:
- http://localhost:9000 (if running locally)
- http://<your-server-IP>:9000 (for remote access)

PREREQUISITES

- Debian/Ubuntu Linux system
- Internet connection
- sudo/root access

RECOMMENDED WORKFLOW

1. First run install-docker.sh
2. Log out and log back in (or run 'newgrp docker')
3. Then run install-portainer.sh
4. Access the Portainer web interface to complete setup

VERIFICATION

After installation, verify both services are running:

Check Docker:
docker --version

Check Portainer container:
docker ps -f name=portainer

SECURITY NOTES

- The current user is added to the docker group which grants root-equivalent privileges
- Portainer has access to your Docker socket, which provides full control over Docker
- For production environments, consider additional security measures

TROUBLESHOOTING

If you encounter issues:
- Verify internet connectivity
- Check for error messages during script execution
- Ensure you've restarted your session after Docker installation
- Check Docker logs: docker logs portainer
