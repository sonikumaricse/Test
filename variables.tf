variable "subscription_id" {
  description = "Subscription ID that hosts the preprod environment resources."
  type        = string
}

variable "private_dns_subscription_id" {
  description = "Subscription ID that hosts the shared private DNS zones."
  type        = string
}

variable "private_dns_resource_group_name" {
  description = "Resource group name that contains the shared private DNS zones."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the shared existing virtual network used by preprod networking resources."
  type        = string
}

variable "platform_private_endpoints_subnet_name" {
  description = "Existing subnet name used for Key Vault, Azure Container Registry, and Storage Account private endpoints."
  type        = string
}

variable "machine_learning_workspace_private_endpoints_subnet_name" {
  description = "Existing subnet name used for Machine Learning workspace private endpoints."
  type        = string
}

variable "project_name" {
  description = "Project name used for backend state naming and deployment identification."
  type        = string
}

variable "deployment_type" {
  description = "Deployment type identifier used for backend state naming."
  type        = string
}

variable "environment_code" {
  description = "Uppercase environment code used in tags."
  type        = string
}

variable "environment_tag" {
  description = "Environment tag used in tags and generic naming."
  type        = string
}

variable "name_environment_tag" {
  description = "Environment token used in resource names."
  type        = string
}

variable "shared_environment_tag" {
  description = "Shared environment token used for common resource groups."
  type        = string
}

variable "region_short" {
  description = "Short region code used in resource names."
  type        = string
}

variable "location" {
  description = "Azure location for the environment resources."
  type        = string
}

variable "workload_tag" {
  description = "Workload token used in resource names."
  type        = string
}

variable "platform_tag" {
  description = "Platform token used in resource names."
  type        = string
}

variable "app_name" {
  description = "Application tag value."
  type        = string
}

variable "owner_name" {
  description = "Owner tag value."
  type        = string
}

variable "owner_email" {
  description = "Owner email tag value."
  type        = string
}

variable "platform_name" {
  description = "Platform tag value."
  type        = string
}

variable "sbs_project_code" {
  description = "SBS project code tag value required by Azure Policy."
  type        = string

  validation {
    condition     = length(trimspace(var.sbs_project_code)) > 0
    error_message = "sbs_project_code must be a non-empty value approved by FinOps/Billing."
  }
}

variable "lifecycle_tag" {
  description = "Lifecycle tag value required by Azure Policy."
  type        = string

  validation {
    condition = contains([
      "Active",
      "Deprecated",
      "ToDelete",
      "Permanent",
      "Temporary",
      "PoC"
    ], var.lifecycle_tag)
    error_message = "lifecycle_tag must be one of: Active, Deprecated, ToDelete, Permanent, Temporary, PoC."
  }
}

variable "end_date" {
  description = "End date tag value required by Azure Policy."
  type        = string

  validation {
    condition     = can(regex("^\\d{4}-\\d{2}-\\d{2}$", var.end_date))
    error_message = "end_date must use the YYYY-MM-DD format."
  }
}

variable "iac_tag" {
  description = "IaC tool tag value."
  type        = string
}

variable "working_hours_fabric_tag" {
  description = "Working Hours tag value for Fabric capacity resources."
  type        = string
}

variable "working_hours_always_on_tag" {
  description = "Working Hours tag value for always-on resources (storage, identities)."
  type        = string
}

variable "fabric_state_subscription_id" {
  description = "Subscription ID that hosts the Fabric Terraform state storage account."
  type        = string
}

variable "fabric_state_resource_group_name" {
  description = "Resource group name that hosts the Fabric Terraform state storage account."
  type        = string
}

variable "fabric_state_storage_account_name" {
  description = "Storage account name that hosts the Fabric Terraform state container."
  type        = string
}

variable "fabric_state_container_name" {
  description = "Blob container name that hosts the Fabric Terraform state file."
  type        = string
}

variable "fabric_state_key" {
  description = "Blob key for the Fabric PREPROD Terraform state file."
  type        = string
}
