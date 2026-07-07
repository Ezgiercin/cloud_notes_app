#!/bin/bash

set -e

docker build -t cloud-notes-app .

docker rm -f cloud-notes-app || true

docker run -d \
  --name cloud-notes-app \
  --restart unless-stopped \
  -p 5000:5000 \
  cloud-notes-app