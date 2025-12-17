terraform {
  required_version = ">= 1.4.6" #min version of the definition module

  backend "azurerm" {}

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.115.0"
    }
  }
}

provider "azurerm" {
  subscription_id = var.azure_provider_default.subscription_id
  tenant_id       = var.azure_provider_default.tenant_id
  features {}
}