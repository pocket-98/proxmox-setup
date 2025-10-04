# makefile to setup proxmox installer with answer.toml

ASSISTANT = proxmox-auto-install-assistant
ISO_PATH = proxmox.iso
ANSWER_PATH = answer.toml
FIRST_PATH = first.sh

OUTPUT_PATH = proxmox-auto.iso

ISO_URL = https://enterprise.proxmox.com/iso/proxmox-ve_9.0-1.iso
ISO_SHA = 228f948ae696f2448460443f4b619157cab78ee69802acc0d06761ebd4f51c3e

.PHONY: all help clean build

all: build

$(ISO_PATH):
	@echo "downloading proxmox iso"
	curl -o $@ -Lk $(ISO_URL)
	@sha256sum $@ | grep $(ISO_SHA) && echo "download verified" || echo "download failed" || rm $@

build: $(OUTPUT_PATH)

$(OUTPUT_PATH): $(ISO_PATH) $(ANSWER_PATH)
	$(ASSISTANT) prepare-iso $(ISO_PATH) --fetch-from iso --answer-file $(ANSWER_PATH) --on-first-boot $(FIRST_PATH) --output $(OUTPUT_PATH)

verify:
	$(ASSISTANT) validate-answer $(ANSWER_PATH)

clean:
	rm $(ISO_PATH)
	rm $(OUTPUT_PATH)

help:
	@echo "makefile to build proxmox install iso"
	@echo "   ex. make all"
