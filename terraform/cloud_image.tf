resource "proxmox_virtual_environment_download_file" "ubuntu_2404" {
  count        = var.image_mode == "download" ? 1 : 0
  content_type = "iso"
  datastore_id = var.pm_datastore_iso
  node_name    = var.pm_node_name
  url          = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
}

resource "proxmox_virtual_environment_file" "ubuntu_2404" {
  count        = var.image_mode == "upload" ? 1 : 0
  content_type = "iso"
  datastore_id = var.pm_datastore_iso
  node_name    = var.pm_node_name

  source_file {
    path = "${path.module}/images/ubuntu-24.04-server-cloudimg-amd64.img"
  }
}