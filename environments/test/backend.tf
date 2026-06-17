terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstateaccounttest"
    container_name       = "tfstatetest"
    key                  = "test.terraform.tfstate"
  }
}