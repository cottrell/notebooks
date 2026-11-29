all:
	cat Makefile

status:
	systemctl --user status freenet

start:
	systemctl --user start freenet

stop:
	systemctl --user stop freenet

restart:
	systemctl --user restart freenet

enable:
	systemctl --user enable freenet

disable:
	systemctl --user disable freenet

logs:
	journalctl --user-unit freenet -f

install:
	./install.sh

uninstall:
	systemctl --user stop freenet || true
	systemctl --user disable freenet || true
	rm -f ~/.config/systemd/user/freenet.service
	systemctl --user daemon-reload
