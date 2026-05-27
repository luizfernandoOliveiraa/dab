environments = {
  dev = {
    location             = "eastus"
    resource_group_name   = "dab-dev-rg"
    storage_account_name  = "dabdevstg001"
    databricks_name       = "dab-dev-dbws"
    tags = {
      environment = "dev"
    }
  }
}

