locals {
  default_tags = {
    project    = var.project_name
    managed_by = "terraform"
  }
}

resource "azurerm_resource_group" "this" {
  for_each = var.environments

  name     = each.value.resource_group_name
  location = each.value.location
  tags     = merge(local.default_tags, each.value.tags, { environment = each.key })
}

resource "azurerm_storage_account" "this" {
  for_each = var.environments

  name                     = each.value.storage_account_name
  resource_group_name      = azurerm_resource_group.this[each.key].name
  location                 = azurerm_resource_group.this[each.key].location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = merge(local.default_tags, each.value.tags, { environment = each.key })
}

resource "azurerm_databricks_workspace" "this" {
  for_each = var.environments

  name                = each.value.databricks_name
  resource_group_name  = azurerm_resource_group.this[each.key].name
  location            = azurerm_resource_group.this[each.key].location
  sku                 = "standard"
  managed_resource_group_name = "${each.value.resource_group_name}-databricks-managed"

  tags = merge(local.default_tags, each.value.tags, { environment = each.key })
}

