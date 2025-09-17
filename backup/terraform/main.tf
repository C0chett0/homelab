resource "proxmox_virtual_environment_file" "haos" {
  node_name    = "pve"
  datastore_id = var.storage
  content_type = "disk-image"
  source_file  = var.haos_qcow2
}

resource "proxmox_virtual_environment_vm" "haos" {
  name      = "haos"
  node_name = "pve"
  started   = true
  on_boot   = true

  agent {
    enabled = true
    type = "virtio"
    }

  cpu {
    cores = 2
    type = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
  }

  efi_disk {
    datastore_id = var.storage
  }
  
  tpm_state {
    version = "v2.0"
  }

  disk {
    interface    = "scsi0"
    datastore_id = var.storage
    file_id      = proxmox_virtual_environment_file.haos.id
    iothread     = true
    discard      = "on"
  }

  network_device {
    model = "virtio"
    bridge = var.bridge
  }
}
