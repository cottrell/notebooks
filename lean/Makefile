.PHONY: all install install-uv install-mcp install-vscode-ext install-all new-math cache check

PATH := $(HOME)/.elan/bin:$(HOME)/.local/bin:$(PATH)
PROJECT ?= math_sandbox

all:
	cat Makefile

install:
	curl https://elan.lean-lang.org/elan-init.sh -sSf | sh

install-uv:
	command -v uv >/dev/null 2>&1 || curl -LsSf https://astral.sh/uv/install.sh | sh

install-mcp: install-uv
	uv tool install lean-lsp-mcp

install-vscode-ext:
	code --install-extension leanprover.lean4

install-all: install install-mcp

new-math:
	lake new $(PROJECT) math
	cd $(PROJECT) && lake exe cache get && lake build

cache:
	cd $(PROJECT) && lake exe cache get

check:
	@elan --version || echo "elan not installed"
	@lean --version || echo "lean not installed"
	@lake --version || echo "lake not installed"
	@uv --version || echo "uv not installed"
	@command -v lean-lsp-mcp && echo "lean-lsp-mcp installed" || echo "lean-lsp-mcp not installed (can also run via: uvx lean-lsp-mcp)"
