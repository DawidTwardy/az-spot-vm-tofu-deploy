terraform {
  required_version = "~> 1.10"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.52"
    }
  }
  backend "azurerm" {
    resource_group_name = "azpkbc-rg-basic-labs"
    container_name      = "tfstate"
    key                 = "azpkbc-lab07b-vm/terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "565469bf-3785-4c06-8f05-1d2f1cfeb549"

}