terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.0.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id = "91f6a357-3abd-402c-bff7-ebba04700917"
}


