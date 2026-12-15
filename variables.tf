variable "azure_region" {
  description = "Azure region where the development VM will be deployed."
  type        = string
  default     = "eastus"
}

variable "tamano_vm" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_B1s"
}

variable "ssh_public_key" {
  description = "OpenSSH public key installed for the VM administrator."
  type        = string
}
