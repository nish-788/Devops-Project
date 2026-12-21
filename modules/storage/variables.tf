variable "prefix" {
  description = "Prefix used for resource names"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to create the storage account in"
  type        = string
}

variable "location" {
  description = "Azure region for the storage account"
  type        = string
}
