output "vm_public_ip" {
  description = "Publiczny adres IP maszyny wirtualnej"
  value       = azurerm_public_ip.pip.ip_address
}

output "vm_private_ip" {
  description = "Prywatny adres IP maszyny wirtualnej"
  value       = azurerm_network_interface.nic.private_ip_address
}

output "ssh_command" {
  description = "Komenda do połączenia się z VM"
  value       = "ssh -i ~/.ssh/id_ed25519_az ${var.vm_admin_username}@${azurerm_public_ip.pip.ip_address}"
}

output "data_disk_id" {
  description = "ID dysku danych"
  value       = [for v in azurerm_managed_disk.data_disk : v.id]
}