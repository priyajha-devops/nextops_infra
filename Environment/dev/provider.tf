terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "rg_pipeline_storage"
    storage_account_name = "infrastorage986534"
    container_name = "infracontainer"
    key = "infraterraform.tfstate"
  
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}