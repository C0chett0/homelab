variable "pm_api_url"   {
    type = string
    default = "https://192.168.1.117:8006/"
}
variable "pm_api_token" {
    type = string
    sensitive = true
}

variable "pm_insecure_tls" {
    type = bool
    default = true
}

#variable "bridge"  { type = string, default = "vmbr0" }
#variable "storage" { type = string, default = "local-lvm" }

# Image HAOS .qcow2 (décompressée)
#variable "haos_qcow2"   { type = string }
