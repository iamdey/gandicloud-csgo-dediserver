#!/usr/bin/env bash

set -o allexport
[[ -f bin/.env.host ]] && source .env
set +o allexport

if [ -z ${IP} ]; then
  echo "  IP of the server not set. Please install it and fill it in .env"
  exit 1
fi

set -ev

# cs2
# scp -p -r host/* debian@${IP}:/home/debian/
# scp -p config/host.json debian@${IP}:/home/debian/

# mc
scp -p -r host_mc/* debian@${IP}:/home/debian/

# ssh debian@${IP} "/home/debian/install-host.sh"
