resource "proxmox_virtual_environment_vm" "vm_database" {
  name      = "db.internal.cochet.cloud"
  node_name = var.pm_node_name

  clone {
    vm_id = proxmox_virtual_environment_vm.tpl_ubuntu_2404.id
  }

  agent {
    enabled = true
  }

  cpu {
    cores = 4
    type = "host"
  }

  memory {
    dedicated = 8192
  }
  
  on_boot       = true
  tags          = ["env-lab", "role-database", "os-ubuntu24"]

  # Disque système (hérité du template)
  # Disque données base de données
  disk {
    interface    = "scsi1"
    datastore_id = "nvme-storage"
    size         = "500"
    discard      = "on"
    backup       = true
    iothread     = true
  }

  initialization {
    # À adapter selon ton init cloud-init
    user_data_file_id = proxmox_virtual_environment_file.db_ci.id
  }
}
