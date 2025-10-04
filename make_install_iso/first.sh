#!/bin/bash
apt update
apt install make git -y

git clone https://github.com/pocket-98/proxmox-setup.git
cd proxmox-setup
make
