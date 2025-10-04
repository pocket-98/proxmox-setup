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
