environments = {
  prod = {
    location             = "eastus"
    resource_group_name   = "dab-prod-rg"
    storage_account_name  = "dabprodstg001"
    databricks_name       = "dab-prod-dbws"
    tags = {
      environment = "prod"
    }
  }
}

