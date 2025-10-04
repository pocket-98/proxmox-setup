# proxmox setup script

## setup
* install make with `apt install make`
* run the script with `make all`

## script functions
* `set_sources`: update `/etc/apt/sources.list.d/` repository urls
* `get_opnsense`: download and extract opnsense iso
* `add_vmbr0`: set the network interfaces for lan and wan bridges
* `remove_alert`: remove the js popup for "no valid subscription"
* `upgrade`: `apt update` and `apt upgrade`
