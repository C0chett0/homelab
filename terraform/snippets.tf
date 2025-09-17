resource "proxmox_virtual_environment_file" "ci_init" {
  content_type = "snippets"
  datastore_id = var.pm_datastore_iso   # ex: "local" (avec "Snippets" activé dans l’UI)
  node_name    = var.pm_node_name

  source_file {
    path = "${path.module}/snippets/ci-init.yaml"
  }
}
