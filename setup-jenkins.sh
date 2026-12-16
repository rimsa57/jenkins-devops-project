#!/bin/bash
set -e

echo "Starting Jenkins..."

docker run -d \
  --name jenkins \
  -p 8080:8080 \
  --group-add "$(stat -c '%g' /var/run/docker.sock)" \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  jenkins/jenkins:lts

echo "Installing required tools..."

docker exec -u root jenkins apt-get update

docker exec -u root jenkins apt-get install -y \
  python3 python3-pip python3-venv docker.io

echo "Verifying installation..."

docker exec jenkins python3 --version
docker exec jenkins docker --version
docker exec jenkins docker ps

echo "Jenkins setup complete."
