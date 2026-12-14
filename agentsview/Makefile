all:
	cat Makefile

install:
	# https://www.agentsview.io/quickstart/
	curl -fsSL https://agentsview.io/install.sh | bash

update:
	type agentsview || curl -fsSL https://agentsview.io/install.sh | bash
	agentsview update --yes

HOST ?= 0.0.0.0
PORT ?= 8088

serve start:
	agentsview serve --host '$(HOST)' --port $(PORT) --no-browser

