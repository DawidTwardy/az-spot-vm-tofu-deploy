variable "project" {
  description = "Project name"
  type        = string
  default     = "azpkbc-lab07b-vm"
}

variable "resource_group_name" {
  description = "Nazwa istniejącej grupy zasobów"
  type        = string
  default     = "azpkbc-rg-basic-labs"
}

variable "vm_size" {
  description = "Rozmiar VM"
  type        = string
  default     = "Standard_B1s"
}

variable "vm_admin_username" {
  description = "Użytkownik admin"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Ścieżka do klucza publicznego SSH"
  type        = string
  default     = "~/.ssh/id_ed25519_az.pub"
}

variable "data_disk_size_gb" {
  description = "Rozmiar dysku danych"
  type        = number
  default     = 16
}

variable "os_disk_storage_type" {
  description = "Typ magazynu dysku OS"
  type        = string
  default     = "Premium_LRS"
}

variable "default_tags" {
  type    = map(string)
  default = {
    environment = "dev"
    project     = "azpkbc-lab07b-vm"
    terraform   = "true"
  }
}