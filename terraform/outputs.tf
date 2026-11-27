locals {
  vm_ips = {
    for name, vm in proxmox_virtual_environment_vm.vm :
    name => try([for ip in flatten(vm.ipv4_addresses) : ip if ip != "127.0.0.1"][0], "unknown")
  }
}

output "vm_ips" {
  value = local.vm_ips
}

# terraform maakt de inventory met de groepen web en db
resource "local_file" "inventory" {
  filename        = "${path.module}/../inventory.ini"
  file_permission = "0644"
  content = templatefile("${path.module}/inventory.tftpl", {
    web = { for name, group in var.vms : name => local.vm_ips[name] if group == "web" }
    db  = { for name, group in var.vms : name => local.vm_ips[name] if group == "db" }
  })
}
