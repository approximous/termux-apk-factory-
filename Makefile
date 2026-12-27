PREFIX ?= $(HOME)/.local/bin

.PHONY: init install clean

init:
	@bash bin/init-factory.sh

install:
	@mkdir -p $(PREFIX)
	@ln -sf $(CURDIR)/bin/mkapk $(PREFIX)/mkapk
	@echo "Installed mkapk -> $(PREFIX)/mkapk"

clean:
	@rm -rf build stage_* *.apk *.dex
