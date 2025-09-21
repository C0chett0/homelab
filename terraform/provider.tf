provider "proxmox" {
  endpoint  = var.pm_endpoint
  api_token = var.pm_api_token
  insecure  = var.pm_insecure_tls

  ssh {
    agent    = false
    username = "root"
    private_key = file("~/.ssh/id_rsa")
  }
}