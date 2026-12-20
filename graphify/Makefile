all:
	cat Makefile

install:
	uv pip install graphifyy
	$(MAKE) skills

update:
	uv pip install --upgrade graphifyy
	$(MAKE) skills

uninstall:
	graphify uninstall
	uv pip uninstall graphifyy

skills:
	graphify install --platform "claude|codex|opencode|gemini|antigravity|agents|claw"

version:
	which -a graphify
	uv pip show graphifyy
