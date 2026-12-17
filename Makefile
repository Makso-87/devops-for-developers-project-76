APP_URL ?=

prepare:
	ansible-playbook playbook.yml -i inventory.ini -t setup

deploy:
	ansible-playbook playbook.yml -i inventory.ini --vault-password-file .vault-password -t deploy

run:
	docker compose up -d

edit-vault:
	ansible-vault edit group_vars/webservers/vault.yml

check:
	@test -n "$(APP_URL)" || { echo "Ошибка: укажи APP_URL, например make check APP_URL=https://example.com"; exit 2; }
	bash scripts/check-release.sh "$(APP_URL)"