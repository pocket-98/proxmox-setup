# makefile to setup proxmox

SETUP_FUNCTIONS = scripts.sh

SET_SOURCES_TMP = .set_sources
REMOVE_ALERT_TMP = .remove_alert
UPGRADE_TMP = .upgrade

.PHONY: all help clean set_sources remove_alert upgrade

all: set_sources remove_alert upgrade

set_sources: $(SET_SOURCES_TMP)
remove_alert: $(REMOVE_ALERT_TMP)
upgrade: $(UPGRADE_TMP)

$(SET_SOURCES_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && set_sources'
	@touch $@

$(REMOVE_ALERT_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && remove_alert'
	@touch $@

$(UPGRADE_TMP):
	@bash -c 'source $(SETUP_FUNCTIONS) && upgrade'
	@touch $@

clean:
	rm $(SET_SOURCES_TMP)
	rm $(REMOVE_ALERT_TMP)
	rm $(UPGRADE_TMP)

help:
	@echo "makefile to setup proxmox"
	@echo "   ex. make all"
