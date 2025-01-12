PHONY: install, install-all, upgrade, line, upgrade-vscode

pre-commit:
	pre-commit install

lint:
	pre-commit run --all-files

install:
	./install-all

upgrade:
	./upgrade

upgrade-vscode:
	./upgrade_vscode
