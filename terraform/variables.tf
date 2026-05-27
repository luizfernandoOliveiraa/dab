variable "project_name" {
  description = "Project name used in resource tags."
  type        = string
  default     = "dab"
}

variable "environments" {
  description = "Per-environment Azure settings."
  type = map(object({
    location            = string
    resource_group_name  = string
    storage_account_name = string
    databricks_name      = string
    tags                 = optional(map(string), {})
  }))
}

