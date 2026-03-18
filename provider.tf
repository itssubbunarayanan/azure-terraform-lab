# -------------------------------------------------------
# Provider Configuration
# -------------------------------------------------------
# Pins the AzureRM provider to the 4.x major version and
# requires Terraform >= 1.5 for for_each stability.
# -------------------------------------------------------

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Uncomment to use remote state in Azure Storage:
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate"
  #   storage_account_name = "sttfstate"
  #   container_name       = "tfstate"
  #   key                  = "linux-vms.tfstate"
  # }
}

provider "azurerm" {
  features {}
}
