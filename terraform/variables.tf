variable "pm_endpoint" {
  description = "URL API Proxmox (avec port)"
  type        = string
  default     = "https://192.168.1.117:8006/"
}

variable "pm_api_token" {
  description = "Token API Proxmox au format user@realm!token=secret"
  type        = string
  sensitive   = true
}

variable "pm_insecure_tls" {
  description = "Autoriser TLS non signé (temporaire, avant ACME)"
  type        = bool
  default     = true
}

variable "pm_node_name" {
  description = "Nom du nœud PVE (ex: pve)"
  type        = string
  default     = "pve"
}

variable "pm_datastore_iso" {
  description = "Datastore pour ISO/images (ex: local)"
  type        = string
  default     = "local"
}

variable "pm_datastore_vm" {
  description = "Datastore pour disques VM (ex: local-lvm)"
  type        = string
  default     = "nvme-thin"
}

variable "image_mode" {
  description = "Méthode d’approvisionnement de l’image: download|upload"
  type        = string
  default     = "download"
}

variable "started" {
  description = "Démarrer la VM"
  type        = bool
  default     = false
}

variable "db_hostname" {
  description = "Hostname pour la VM base de données"
  type        = string
  default     = "db"
}

variable "mon_hostname" {
  description = "Hostname pour la VM monitoring"
  type        = string
  default     = "mon"
}

variable "edge_hostname" {
  description = "Hostname pour la VM edge"
  type        = string
  default     = "edge"
}

variable "dns_hostname" {
  description = "Hostname pour la VM DNS"
  type        = string
  default     = "dns"
}