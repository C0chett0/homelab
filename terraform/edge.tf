# Déploie une première VM en clonant le template
resource "proxmox_virtual_environment_vm" "edge_internal_cochet_cloud" {
  name      = "edge.internal.cochet.cloud"
  node_name = var.pm_node_name

  clone {
    vm_id = proxmox_virtual_environment_vm.tpl_ubuntu_2404.id
  }

  # On peut ajuster CPU/RAM ici sans toucher au template
  cpu {
    cores = 2
  }
  memory {
    dedicated = 2048
  }

  # Exemple: tag pour filtre dans l’UI PVE
  tags = ["env-lab", "os-ubuntu24", "network"]

  initialization {
    user_data_file_id = proxmox_virtual_environment_file.edge_ci.id
  }
}

# S'assure que le scan known_hosts se fait après la création de cette VM
resource "null_resource" "edge_known_hosts" {
  depends_on = [proxmox_virtual_environment_vm.edge_internal_cochet_cloud]

  triggers = {
    hostname = proxmox_virtual_environment_vm.edge_internal_cochet_cloud.name
  }

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    command     = <<-EOT
      set -euo pipefail
      KNOWN_HOSTS="$HOME/.ssh/known_hosts"
      mkdir -p "$HOME/.ssh"
      touch "$KNOWN_HOSTS"
      chmod 600 "$KNOWN_HOSTS"
      host="${self.triggers.hostname}"
      ssh-keygen -R "$host" >/dev/null 2>&1 || true
      if ssh-keyscan -T 10 -t rsa,ecdsa,ed25519 "$host" 2>/dev/null | tee -a "$KNOWN_HOSTS" >/dev/null; then
        echo "Ajouté à known_hosts: $host"
      else
        echo "Avertissement: impossible de scanner $host (peut être en boot / DNS non prêt)"
      fi
    EOT
  }
}