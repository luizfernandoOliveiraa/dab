output "resource_group_names" {
  value = {
    for env, rg in azurerm_resource_group.this : env => rg.name
  }
}

output "storage_account_names" {
  value = {
    for env, sa in azurerm_storage_account.this : env => sa.name
  }
}

output "databricks_workspace_urls" {
  value = {
    for env, ws in azurerm_databricks_workspace.this : env => ws.workspace_url
  }
}

