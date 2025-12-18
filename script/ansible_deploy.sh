#!/usr/bin/env bash

set -euo pipefail

docker run -d \
  --name devops-target \
  --privileged \
  -p 2222:22 \
  -e CONTAINER_USER=ansible \
  -e CONTAINER_PASSWORD=securepass \
  lscr.io/linuxserver/openssh-server:latest
