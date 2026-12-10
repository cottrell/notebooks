all:
	cat Makefile

install:
	# https://msgvault.io/docs/setup/
	curl -fsSL https://msgvault.io/install.sh | bash

update:
	type msgvault || curl -fsSL https://msgvault.io/install.sh | bash
	msgvault update
