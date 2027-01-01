#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "Run this with sudo"
  exit 1
fi

apt-get update
apt-get install -y docker.io
snap list aws-cli >/dev/null 2>&1 || snap install aws-cli --classic
systemctl enable --now docker

docker --version
/snap/bin/aws --version
echo "Server is ready"
