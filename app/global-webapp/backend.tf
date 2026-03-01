terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-labs-tfstate-rg"
    storage_account_name = "terraformlabsbd38ab"
    container_name       = "tfstate"
    key                  = "global-webapp.tfstate"
  }
}
