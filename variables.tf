variable "prefix" {
  description = "Prefix used for Azure resource names"
  type        = string
  default     = "handson"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "centralus"
}

variable "admin_username" {
  description = "VM admin username"
  type        = string
  default     = "azureuser"
}

variable "vm_size" {
  description = "Size of the VM (B1s is cheap / free-tier friendly)"
  type        = string
  default     = "Standard_B1s"
}

variable "my_ip" {
  description = "Your public IPv4 address, without /32. SSH is only allowed from this IP. Find it with: curl -s https://ifconfig.me"
  type        = string

  validation {
    condition     = can(regex("^(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$", var.my_ip))
    error_message = "my_ip must be a valid IPv4 address, without /32, e.g. \"203.0.113.10\"."
  }
}
