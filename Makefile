ANSIBLE_ARGS ?=
APP_URL ?=

prepare:
	ansible-playbook playbook.yml -i inventory.ini --vault-password-file .vault-password -t setup $(ANSIBLE_ARGS)

deploy:
	ansible-playbook playbook.yml -i inventory.ini --vault-password-file .vault-password -t deploy $(ANSIBLE_ARGS)

run:
	docker compose up -d $(ANSIBLE_ARGS)

edit-vault:
	ansible-vault edit group_vars/webservers/vault.yml

check:
	@test -n "$(APP_URL)" || { echo "Ошибка: укажи APP_URL, например make check APP_URL=https://example.com"; exit 2; }
	bash scripts/check-release.sh "$(APP_URL)"

install-deps:
	- ansible-galaxy role install -r requirements.yml
	- ansible-galaxy collection install -r requirements.yml
