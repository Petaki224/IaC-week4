locals {
  vm_ip = try([for ip in flatten(proxmox_virtual_environment_vm.vm.ipv4_addresses) : ip if ip != "127.0.0.1"][0], "unknown")
}

output "vm_ip" {
  value = local.vm_ip
}

# terraform maakt de inventory met app_name=demoapp
resource "local_file" "inventory" {
  filename        = "${path.module}/../inventory.ini"
  file_permission = "0644"
  content = templatefile("${path.module}/inventory.tftpl", {
    name = proxmox_virtual_environment_vm.vm.name
    ip   = local.vm_ip
  })
}
