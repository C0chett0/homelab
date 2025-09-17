SHELL := /bin/bash

.PHONY: images tf-init tf-plan tf-apply bootstrap infra apps mon

images:
	./scripts/download-images.sh

tf-init:
	cd terraform && terraform init

tf-plan:
	cd terraform && terraform plan

tf-apply:
	cd terraform && terraform apply

bootstrap:
	ansible-playbook -i ansible/inventory/hosts.yml ansible/playbooks/00_bootstrap.yml

infra:
	ansible-playbook -i ansible/inventory/hosts.yml ansible/playbooks/10_infra.yml

apps:
	ansible-playbook -i ansible/inventory/hosts.yml ansible/playbooks/20_apps.yml

mon:
	ansible-playbook -i ansible/inventory/hosts.yml ansible/playbooks/90_monitoring.yml
