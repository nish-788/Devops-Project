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

  description = "Size of the vm (B1 is cheap/free-tier friendly)"
  type        = string
  default     = "Standard_D2s_v3"
}


variable "my_ip" {
  description = "223.181.48.79"
  type        = string
}