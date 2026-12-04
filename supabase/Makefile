all:
	cat Makefile

install:
	mkdir -p ~/.local/bin
	curl -fsSL https://github.com/supabase/cli/releases/latest/download/supabase_linux_amd64.tar.gz | tar -xz -C ~/.local/bin supabase
	chmod +x ~/.local/bin/supabase

update: install

version:
	supabase --version

login:
	supabase login

status:
	supabase status
