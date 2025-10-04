# makefile to setup proxmox

SETUP_FUNCTIONS = scripts.sh

SET_SOURCES_TMP = .done_set_sources
GET_OPNSENSE_TMP = .done_get_opnsense
ADD_VMBR0_TMP = .done_add_vmbr0
REMOVE_ALERT_TMP = .done_remove_alert
UPGRADE_TMP = .done_upgrade

.PHONY: all help clean set_sources get_opnsense add_vmbr0 remove_alert upgrade

all: set_sources get_opnsense add_vmbr0 remove_alert upgrade

set_sources: $(SET_SOURCES_TMP)
get_opnsense: $(GET_OPNSENSE_TMP)
add_vmbr0: $(ADD_VMBR0_TMP)
remove_alert: $(REMOVE_ALERT_TMP)
upgrade: $(UPGRADE_TMP)

$(SET_SOURCES_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && set_sources'
	@touch $@

$(GET_OPNSENSE_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && get_opnsense'
	@touch $@

$(ADD_VMBR0_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && add_vmbr0'
	@touch $@

$(REMOVE_ALERT_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && remove_alert'
	@touch $@

$(UPGRADE_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && upgrade'
	@touch $@

clean:
	rm -f $(SET_SOURCES_TMP)
	rm -f $(GET_OPNSENSE_TMP)
	rm -f $(ADD_VMBR0_TMP)
	rm -f $(REMOVE_ALERT_TMP)
	rm -f $(UPGRADE_TMP)

help:
	@echo "makefile to setup proxmox"
	@echo "   ex. make all"
