resource "proxmox_virtual_environment_vm" "mon_internal_cochet_cloud" {
  name      = "mon.internal.cochet.cloud"
  node_name = var.pm_node_name

  clone { vm_id = proxmox_virtual_environment_vm.tpl_ubuntu_2404.id }

  agent { enabled = true }

  cpu { cores = 2 }
  memory { dedicated = 4096 }

  initialization {
    user_data_file_id = proxmox_virtual_environment_file.mon_ci.id
  }

  # DATA: épais (thick) pour la TSDB Prometheus
  disk {
    interface    = "scsi1"
    datastore_id = "nvme-storage"
    size         = "150"
    discard      = "on"
    backup       = false       # exclu des backups PVE
    iothread     = true        # si dispo
  }

  scsi_hardware = "virtio-scsi-single"
  on_boot       = true
  tags          = ["env-lab","role-monitoring","os-ubuntu24"]
}
