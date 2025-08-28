#!/usr/bin/env bash

set -ev

# This script is based on https://linuxgsm.com/servers/csgoserver/

echo "Install server on Debian >= 12"
echo ""
echo "  Install dependencies"
echo ""

# Add Docker's official GPG key:
sudo apt-get update
sudo apt-get install ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# Add the repository to Apt sources:
echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian \
  "$(. /etc/os-release && echo "$VERSION_CODENAME")" stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update


sudo apt-get upgrade
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo usermod -aG docker $USER

# Install tools
sudo apt install curl wget tmux htop

# sudo apt install curl wget file tar bzip2 gzip unzip bsdmainutils python3 util-linux ca-certificates binutils bc jq tmux netcat lib32gcc-s1 lib32stdc++6 libsdl2-2.0-0:i386

# echo "  Install as a service"
# echo ""

# sudo cp templates/csgoserver.service /etc/systemd/system/
# sudo systemctl daemon-reload
# systemctl enable csgoserver

# echo "  add user"
# echo ""

# sudo useradd csgoserver
# sudo su - csgoserver

# echo "  get csgoserver"
# wget -O linuxgsm.sh https://linuxgsm.sh && chmod +x linuxgsm.sh && bash linuxgsm.sh csgoserver

# echo "  install csgoserver"
# # Installing server on the default conf 1CPU 2Ghz - 2Go RAM is slow
# # even over scalled, verifying files is slow
# ./csgoserver install

# echo "  /!\\ GSLT configuration is not supported, it must be set manually."

mkdir -p $(pwd)/cs2-data
chmod 777 $(pwd)/cs2-data # Makes sure the directory is writeable by the unprivileged container user

# docker run -d --net=host -v $(pwd)/cs2-data:/home/steam/cs2-dedicated/ --name=cs2-dedicated -e STEAMUSER={YOUR_STEAM_USER} -e STEAMPASS={YOUR_STEAM_PASSWD} joedwards32/cs2
