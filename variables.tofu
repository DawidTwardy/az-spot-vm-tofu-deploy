variable "project" {
  description = "Project name"
  type        = string
  default     = "azpkbc-lab07a-vnet"
}

variable "resource_group_name" {
  description = "Nazwa istniejącej grupy zasobów dla laboratoriów zwiazanych z VM"
  type        = string
  nullable    = false
  default     = "azpkbc-rg-advanced-labs"
}

variable "vnet_address_space" {
  description = "Przestrzeń adresowa sieci wirtualnej"
  type        = list(string)
  default     = [
    "10.0.0.0/20"
  ]
}

variable "subnets_map" {
  description = "Prefiksy adresu podsieci"
  type        = map(string)
  default     = {
    a = "10.0.1.0/24"
    b = "10.0.2.0/24"
    c = "10.0.3.0/24"
  }
}

variable "subnet_name_prefix" {
  description = "Prefix nazwy subnetów"
  type        = string
  default     = "subnet"
}

variable "default_tags" {
  description = "Typowe tagi dla zasobów."
  type        = map(string)
  default = {
    environment = "dev"
    project     = "prc-lab"
    lab         = "07"
    group       = "14Kx"
    subgroup    = "K0x"
    owner       = "Xavras Wyżryn"
  }
}

variable "ARM_SA_TFSTATE_NAME" {
  description = "Nazwa Storage Account dla backendu stanu Terraform"
  type        = string
  nullable    = false
  # from ENV
}
