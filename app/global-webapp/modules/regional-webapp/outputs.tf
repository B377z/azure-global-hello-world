output "public_ip_id" {
  description = "Resource ID of the public IP (needed for Traffic Manager endpoint)"
  value       = azurerm_public_ip.pip.id
}

output "public_ip_address" {
  description = "The actual IP address assigned to the VM"
  value       = azurerm_public_ip.pip.ip_address
}

output "fqdn" {
  description = "Fully qualified domain name for direct access to this VM"
  value       = azurerm_public_ip.pip.fqdn
}

output "vm_id" {
  description = "Resource ID of the virtual machine"
  value       = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  description = "Name of the virtual machine"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "vnet_id" {
  description = "Resource ID of the virtual network"
  value       = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  description = "Name of the virtual network"
  value       = azurerm_virtual_network.vnet.name
}

output "public_subnet_a_id" {
  description = "Resource ID of public subnet A"
  value       = azurerm_subnet.public_subnet_a.id
}

/*output "public_subnet_b_id" {
  description = "Resource ID of public subnet B"
  value*/

output "admin_username" {
  description = "Admin username for SSH access"
  value       = azurerm_linux_virtual_machine.vm.admin_username
}