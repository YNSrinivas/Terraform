terraform {
  backend "azurerm" {
    resource_group_name  = "test123"
    storage_account_name = "storagetest898587"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}