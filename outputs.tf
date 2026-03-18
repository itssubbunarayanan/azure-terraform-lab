# -------------------------------------------------------
# Outputs
# -------------------------------------------------------

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "vnet_name" {
  description = "Name of the virtual network"
  value       = azurerm_virtual_network.main.name
}

output "vnet_id" {
  description = "Resource ID of the virtual network"
  value       = azurerm_virtual_network.main.id
}

output "subnet_id" {
  description = "Resource ID of the subnet"
  value       = azurerm_subnet.main.id
}

output "nsg_id" {
  description = "Resource ID of the network security group"
  value       = azurerm_network_security_group.main.id
}

output "vm_names" {
  description = "Map of VM index to VM name"
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm :
    k => vm.name
  }
}

output "vm_private_ips" {
  description = "Map of VM index to private IP address"
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm :
    k => vm.private_ip_address
  }
}

output "vm_public_ips" {
  description = "Map of VM index to public IP address"
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm :
    k => vm.public_ip_address
  }
}

output "ssh_commands" {
  description = "Ready-to-use SSH commands for each VM"
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm :
    k => "ssh ${var.admin_username}@${vm.public_ip_address}"
  }
}
