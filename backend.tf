terraform {
  backend "azurerm" {
    resource_group_name  = "WorkloadRG"
    storage_account_name = "storagetest898587"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}