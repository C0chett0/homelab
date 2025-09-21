# Data source lecture seule pour tester la connexion
data "proxmox_virtual_environment_version" "pve" {}

# Ajoute automatiquement les clés SSH des VMs créées au known_hosts local
# Utilise ssh-keyscan sur les hostnames/IPs disponibles.
# Note: on s'appuie sur les noms DNS si l'IP n'est pas encore exposée.
locals {
  managed_vm_hostnames = [
    # Ajouter ici les hostnames des VMs gérées par ce module/projet
    proxmox_virtual_environment_vm.dns_internal_cochet_cloud.name,
    proxmox_virtual_environment_vm.edge_internal_cochet_cloud.name,
    proxmox_virtual_environment_vm.mon_internal_cochet_cloud.name,
    proxmox_virtual_environment_vm.vm_database.name,
  ]
}

resource "null_resource" "ssh_known_hosts_update" {
  # Re-déclenchement si la liste change
  triggers = {
    hosts = join(",", local.managed_vm_hostnames)
  }

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    command     = <<-EOT
      set -euo pipefail
      KNOWN_HOSTS="$HOME/.ssh/known_hosts"
      mkdir -p "$HOME/.ssh"
      touch "$KNOWN_HOSTS"
      chmod 600 "$KNOWN_HOSTS"
      for host in $(echo "${self.triggers.hosts}" | tr ',' ' '); do
        # Supprime les entrées existantes pour éviter les doublons/anciennes clés
        ssh-keygen -R "$host" >/dev/null 2>&1 || true
        # Récupère les clés (rsa,ecdsa,ed25519) et les ajoute si disponibles
        if ssh-keyscan -T 5 -t rsa,ecdsa,ed25519 "$host" 2>/dev/null | tee -a "$KNOWN_HOSTS" >/dev/null; then
          echo "Ajouté à known_hosts: $host"
        else
          echo "Avertissement: impossible de scanner $host (peut être en boot / sans DNS)"
        fi
      done
    EOT
  }
}

output "pve_api_version" {
  value = data.proxmox_virtual_environment_version.pve.version
}