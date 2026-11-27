# Proxmox connection
variable "pm_endpoint" {
  type    = string
  default = "https://192.168.1.32:8006/"
}

variable "pm_api_token" {
  description = "proxmox api token"
  type        = string
  sensitive   = true
}

variable "pm_ssh_private_key_file" {
  description = "ssh key voor root op pve1"
  type        = string
  default     = "~/.ssh/homelab"
}

variable "node_name" {
  type    = string
  default = "pve1"
}

# Storage / netwerk
variable "image_datastore" {
  type    = string
  default = "local"
}

variable "snippets_datastore" {
  description = "storage waar snippets aan staat"
  type        = string
  default     = "local"
}

variable "vm_datastore" {
  type    = string
  default = "local-lvm"
}

variable "bridge" {
  type    = string
  default = "vmbr0"
}

variable "ubuntu_image_url" {
  type    = string
  default = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
}

# VM sizing
variable "vm_cores" {
  type    = number
  default = 1
}

variable "vm_memory" {
  description = "in MB"
  type        = number
  default     = 2048
}

variable "vm_disk_size" {
  description = "in GB"
  type        = number
  default     = 10
}

# Cloud-init
variable "vm_user" {
  type    = string
  default = "iac"
}

variable "ssh_public_key_file" {
  description = "ed25519 public key"
  type        = string
  default     = "~/.ssh/homelab.pub"
}

variable "packages" {
  type    = list(string)
  default = []
}

# VMs: naam => ansible groep
variable "vms" {
  type = map(string)
  default = {
    "web-1" = "web"
    "web-2" = "web"
    "db-1"  = "db"
  }
}
