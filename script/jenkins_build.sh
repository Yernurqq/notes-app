#!/usr/bin/env bash

set -euo pipefail

docker build -t my-jenkins:custom -f Dockerfile.jenkins .
