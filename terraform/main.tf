# Lab 4 opdracht 1: 1 vm op proxmox, inloggen met ssh key

locals {
  ssh_public_key = trimspace(file(pathexpand(var.ssh_public_key_file)))
}

resource "proxmox_download_file" "ubuntu" {
  content_type = "iso"
  datastore_id = var.image_datastore
  node_name    = var.node_name
  url          = var.ubuntu_image_url
  file_name    = "noble-cloudimg-week4.img"
}

resource "proxmox_virtual_environment_file" "user_data" {
  content_type = "snippets"
  datastore_id = var.snippets_datastore
  node_name    = var.node_name

  source_raw {
    file_name = "week4-vm-user-data.yaml"
    data = templatefile("${path.module}/cloud-init/user-data.yaml.tftpl", {
      hostname       = "week4-vm"
      username       = var.vm_user
      ssh_public_key = local.ssh_public_key
      packages       = var.packages
    })
  }
}

resource "proxmox_virtual_environment_vm" "vm" {
  name      = "week4-vm"
  node_name = var.node_name
  tags      = ["iac", "week4"]

  agent {
    enabled = true
  }

  cpu {
    cores = var.vm_cores
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = var.vm_memory
  }

  disk {
    datastore_id = var.vm_datastore
    file_id      = proxmox_download_file.ubuntu.id
    interface    = "virtio0"
    size         = var.vm_disk_size
  }

  network_device {
    bridge = var.bridge
  }

  initialization {
    datastore_id      = var.vm_datastore
    user_data_file_id = proxmox_virtual_environment_file.user_data.id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  operating_system {
    type = "l26"
  }

  serial_device {}
}
