output "resource_group_name" {
  description = "The Azure Resource Group name."
  value       = azurerm_resource_group.rg.name
}

output "public_ip_address" {
  description = "The public IP address of the VM."
  value       = azurerm_public_ip.public_ip.ip_address
}
output "website_url" {
  description = "The URL of the website hosted on the VM."
  value       = "http://${azurerm_public_ip.public_ip.ip_address}"
}

output "ssh_private_key" {
  description = "The private SSH key for accessing the VM."
  value       = tls_private_key.ssh_key.private_key_pem
  sensitive   = true
}

output "ssh_command" {
  description = "The SSH command to access the VM."
  value       = "ssh -i id_rsa.pem ${var.admin_username}@${azurerm_public_ip.public_ip.ip_address}"
}

output "storage_account_name" {
  description = "The name of the Storage Account."
  value       = module.storage.storage_account_name
}