terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstateaccountprod"
    container_name       = "tfstateprod"
    key                  = "prod.terraform.tfstate"
  }
}