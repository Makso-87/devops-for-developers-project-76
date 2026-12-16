setup:
	ansible-playbook playbook.yml -i inventory.ini -t setup

deploy:
	ansible-playbook playbook.yml -i inventory.ini -t deploy

run:
	docker compose up -d