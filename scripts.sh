#!/bin/bash

############################################################
# update apt sources.d for no-subscription
############################################################
set_sources() {
    cd /etc/apt/sources.list.d
    echo "updating proxmox apt sources"

    f="ceph.sources"
    echo "  - $f"
    sed -Ei 's|^Components: enterprise|Components: no-subscription|' "$f"
    sed -Ei 's|https://enterprise|http://download|' "$f"

    f="pve-enterprise.sources"
    echo "  - $f"
    sed -Ei 's|^Components: pve-enterprise|Components: pve-no-subscription|' "$f"
    sed -Ei 's|https://enterprise|http://download|' "$f"
}

get_opnsense() {
    cd /var/lib/vz/template/iso/
    f="opnsense-25.7.iso"
    final_sha="36ec856ad34d1a497e9edd19183ac2b63aa3f9bb9ff7e7ff7cdc93d319a3ec2c"
    if [ -f "$f" ]; then
        echo "checking opnsense download sha256"
        if sha256sum "$f" | grep "$final_sha" >> /dev/null; then
            echo "verified opnsense download"
	    exit 0
	fi
    fi
    echo "downloading opnsense"
    url="https://mirror.ams1.nl.leaseweb.net/opnsense/releases/25.7/OPNsense-25.7-dvd-amd64.iso.bz2"
    sha="fa4b30df3f5fd7a2b1a1b2bdfaecfe02337ee42f77e2d0ae8a60753ea7eb153e"
    f2="opnsense-25.7.iso.bz2"
    curl -o "$f2" -Lk "$url"
    if sha256sum "$f2" | grep "$sha" >> /dev/null; then
        echo "verified sha256 on downloaded opnsense image"
    else
        echo "error: download of opnsense not verified" >&2
        exit 1
    fi
    echo "extracting compressed img"
    bunzip2 -d "$f2" -c > "$f"
    echo "finished extracting opnsense"
    rm "$f2"
}

GATEWAY_IP=192.168.1.1
OPNSENSE_WAN_IP=192.168.1.6/24
OPNSENSE_LAN_IP=192.168.5.1
PROXMOX_LAN_IP=192.168.5.2/24

add_vmbr0() {
    cd /etc/network
    cp interfaces interfaces.bak
    echo "adding network interface vmbr1 for wan ip"
    sed -Ei "s|iface vmbr0|iface vmbr1|" interfaces
    echo "changing network interface vmbr0 to use lan ip"
    sed -Ei "s|auto vmbr0|auto vmbr0\niface vmbr0\n\taddress ${PROXMOX_LAN_IP}\n\tgateway ${OPNSENSE_LAN_IP}\n\tbridge-ports none\n\tbridge-stp off\n\tbridge-fd 0\n\nauto vmbr1|" interfaces
    systemctl restart networking
    https://mirror.pit.teraswitch.com/archlinux/iso/2025.10.01/archlinux-2025.10.01-x86_64.iso
}

remove_alert() {
    cd /usr/share/javascript/proxmox-widget-toolkit
    echo "removing no-subscription alert"
    f="proxmoxlib.js"
    line=$(grep -n -A4 "res.data.status.toLowerCase() !== 'active'" "$f"| grep Ext.Msg.show | cut -d"-" -f1)
    sed -Ei "${line}s|Ext.Msg.show|void|" "$f"
}

upgrade() {
    echo "upgrading system"
    apt update
    apt upgrade -y
}
