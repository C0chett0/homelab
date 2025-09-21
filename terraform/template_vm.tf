# Crée un template VM à partir de l’image cloud Ubuntu
resource "proxmox_virtual_environment_vm" "tpl_ubuntu_2404" {
  name      = "tpl-ubuntu-24.04"
  node_name = var.pm_node_name

  # Firmware UEFI conseillé pour Ubuntu récents
  bios    = "ovmf"
  machine = "q35"

  scsi_hardware = "virtio-scsi-single"

  on_boot = true

  # Réseau (bridge par défaut)
  network_device {
    bridge = "vmbr0"
  }

  # Activer l’agent QEMU côté PVE (le paquet sera installé via cloud-init/Ansible)
  agent {
    enabled = true
  }

  # Astuce compat Ubuntu/Debian lors du resize de disque (kernel panic évité)
  serial_device {
    device = "socket"
  }

  # Disque système à partir de l’image téléchargée
  disk {
    interface    = "scsi0"
    datastore_id = var.pm_datastore_vm # ex: local-lvm
    file_id      = var.image_mode == "download" ? proxmox_virtual_environment_download_file.ubuntu_2404[0].id : proxmox_virtual_environment_file.ubuntu_2404[0].id
    size         = "20" # Go
    file_format  = "raw"
  }

  # Disque EFI pour OVMF
  efi_disk {
    datastore_id = var.pm_datastore_vm
    file_format       = "raw"
    type              = "4m"
    pre_enrolled_keys = true
  }

  # Cloud-init minimal (userdata intégrée au disque CI)
  initialization {
    datastore_id = var.pm_datastore_vm

    # DHCP par défaut
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    dns {
      domain  = "internal.cochet.cloud"
      servers = ["192.168.1.22"]
    }

    user_data_file_id = proxmox_virtual_environment_file.ci_init.id
  }

  # Marque la VM comme template pour clonage rapide
  template = true
}