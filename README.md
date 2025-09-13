# Homelab Skeleton

Terraform + Ansible + Traefik + Pi-hole + DB-lab + Monitoring.
Voir `Makefile` pour les commandes utiles.

## Démarrage rapide
1. `make images` (facultatif) — télécharge ISO/QCOW2
2. `make tf-init && make tf-plan` — init Terraform
3. `make bootstrap` — base + docker via Ansible
4. `make infra` — Traefik + Pi-hole
5. `make apps` — DB-lab (Redis, PG15/16, MySQL, MariaDB)
6. `make mon` — Prometheus, Grafana, Alertmanager, Blackbox

Adapte `ansible/inventory/hosts.yml` et `ansible/group_vars/all.yml` à ton infra.
