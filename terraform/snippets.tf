resource "proxmox_virtual_environment_file" "ci_init" {
  content_type = "snippets"
  datastore_id = var.pm_datastore_iso   # ex: "local" (avec "Snippets" activé dans l’UI)
  node_name    = var.pm_node_name

  source_file {
    path = "${path.module}/snippets/ci-init.yaml"
  }
}

# Rendu cloud-init paramétré par VM (hostname)
data "template_file" "db_user_data" {
  template = file("${path.module}/snippets/ci-init.tpl.yaml")

  vars = {
    hostname = var.db_hostname
  }
}

resource "local_file" "db_user_data" {
  content  = data.template_file.db_user_data.rendered
  filename = "${path.module}/snippets/generated-db-user-data.yaml"
}

resource "proxmox_virtual_environment_file" "db_ci" {
  content_type = "snippets"
  datastore_id = var.pm_datastore_iso
  node_name    = var.pm_node_name

  source_file {
    path = local_file.db_user_data.filename
  }
}

data "template_file" "mon_user_data" {
  template = file("${path.module}/snippets/ci-init.tpl.yaml")

  vars = {
    hostname = var.mon_hostname
  }
}

resource "local_file" "mon_user_data" {
  content  = data.template_file.mon_user_data.rendered
  filename = "${path.module}/snippets/generated-mon-user-data.yaml"
}

resource "proxmox_virtual_environment_file" "mon_ci" {
  content_type = "snippets"
  datastore_id = var.pm_datastore_iso
  node_name    = var.pm_node_name

  source_file {
    path = local_file.mon_user_data.filename
  }
}

data "template_file" "edge_user_data" {
  template = file("${path.module}/snippets/ci-init.tpl.yaml")

  vars = {
    hostname = var.edge_hostname
  }
}

resource "local_file" "edge_user_data" {
  content  = data.template_file.edge_user_data.rendered
  filename = "${path.module}/snippets/generated-edge-user-data.yaml"
}

resource "proxmox_virtual_environment_file" "edge_ci" {
  content_type = "snippets"
  datastore_id = var.pm_datastore_iso
  node_name    = var.pm_node_name

  source_file {
    path = local_file.edge_user_data.filename
  }
}

data "template_file" "dns_user_data" {
  template = file("${path.module}/snippets/ci-init.tpl.yaml")

  vars = {
    hostname = var.dns_hostname
  }
}

resource "local_file" "dns_user_data" {
  content  = data.template_file.dns_user_data.rendered
  filename = "${path.module}/snippets/generated-dns-user-data.yaml"
}

resource "proxmox_virtual_environment_file" "dns_ci" {
  content_type = "snippets"
  datastore_id = var.pm_datastore_iso
  node_name    = var.pm_node_name

  source_file {
    path = local_file.dns_user_data.filename
  }
}
