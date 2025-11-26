provider "azurerm" {
  features {}
  subscription_id = "ac6e8c49-833e-427d-bcc4-87042af5ddaf"

}

# Create Resource Group
resource "azurerm_resource_group" "rg" {
  name     = "yc4-basics-rg18702"
  location = "centralindia"
  tags = {
    Project = "Week7Lab"
    Owner   = "Pragya"
  }
}

# Create Storage Account
resource "azurerm_storage_account" "storage" {
  name                     = "yc4storage18702"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# Create Storage Container for static website
resource "azurerm_storage_container" "web" {
  name                  = "web"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "blob"
}


