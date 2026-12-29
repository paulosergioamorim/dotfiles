# discord rewrites its settings, so they are copied once instead of linked
FOLDERS := $(filter-out discord/,$(wildcard */))
DISCORD := .config/discord/settings.json

.PHONY: all discord-settings

all: $(FOLDERS) discord-settings
	stow -R $(FOLDERS)

discord-settings:
	stow -D discord
	mkdir -p ../$(dir $(DISCORD))
	[ -e ../$(DISCORD) ] || cp discord/$(DISCORD) ../$(DISCORD)
