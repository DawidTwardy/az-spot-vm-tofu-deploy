# output "vnet_id" {
#   description = "ID sieci wirtualnej"
#   value       = azurerm_virtual_network.vnet.id
# }
#
# output "vnet_name" {
#   description = "Nazwa sieci wirtualnej"
#   value       = azurerm_virtual_network.vnet.name
# }
#
# output "subnet_ids" {
#   description = "Map of subnet IDs"
#   value       = { for k, v in azurerm_subnet.subnet : k => v.id }
# }
#
# output "subnet_names" {
#   description = "Map of subnet names"
#   value       = { for k, v in azurerm_subnet.subnet : k => v.name }
# }
#
# output "nat_gateway_id" {
#   description = "ID NAT Gateway"
#   value       = azurerm_nat_gateway.nat.id
# }
#
# output "nat_gateway_name" {
#   description = "Nazwa NAT Gateway"
#   value       = azurerm_nat_gateway.nat.name
# }
#
# output "nat_public_ip" {
#   description = "Publiczny adres IP NAT Gateway"
#   value       = azurerm_public_ip.nat_pip.ip_address
# }
