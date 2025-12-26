#!/bin/bash

set -e

mkdir -p /data
curl -sSL https://github.com/portainer/portainer/releases/download/2.16.2/portainer-2.16.2-linux-amd64.tar.gz | tar -xzo -C /usr/local/bin

exec /usr/local/bin/portainer/portainer --bind :9443 --http-disabled --data /data