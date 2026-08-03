data "terraform_remote_state" "fabric_preprod_workspaces" {
  backend = "azurerm"

  config = {
    subscription_id      = var.fabric_state_subscription_id
    resource_group_name  = var.fabric_state_resource_group_name
    storage_account_name = var.fabric_state_storage_account_name
    container_name       = var.fabric_state_container_name
    key                  = var.fabric_state_key
    use_azuread_auth     = true
  }
}

data "azurerm_resource_group" "network" {
  name = local.resource_group_names.network
}

data "azurerm_virtual_network" "shared" {
  name                = var.virtual_network_name
  resource_group_name = data.azurerm_resource_group.network.name
}

data "azurerm_subnet" "platform_private_endpoints" {
  # Shared subnet for Key Vault, ACR, and Storage Account private endpoints.
  name                 = var.platform_private_endpoints_subnet_name
  virtual_network_name = data.azurerm_virtual_network.shared.name
  resource_group_name  = data.azurerm_resource_group.network.name
}

data "azurerm_subnet" "machine_learning_workspace_private_endpoints" {
  # Dedicated subnet for Machine Learning workspace private endpoints.
  name                 = var.machine_learning_workspace_private_endpoints_subnet_name
  virtual_network_name = data.azurerm_virtual_network.shared.name
  resource_group_name  = data.azurerm_resource_group.network.name
}

data "azurerm_resource_group" "management" {
  name = local.resource_group_names.management
}

# data "azurerm_resource_group" "apigateway" {
#   name = local.resource_group_names.apigateway
# }
# data "azurerm_resource_group" "datagateway" {
#   name = local.resource_group_names.datagateway
# }
data "azurerm_resource_group" "security" {
  name = local.resource_group_names.security
}

data "azurerm_resource_group" "automation" {
  name = local.resource_group_names.automation
}

data "azurerm_resource_group" "dataocean" {
  name = local.resource_group_names.dataocean
}

data "azurerm_resource_group" "selfservice" {
  name = local.resource_group_names.selfservice
}

data "azurerm_resource_group" "machinelearning" {
  name = local.resource_group_names.machinelearning
}

data "azurerm_resource_group" "dataproduct" {
  name = local.resource_group_names.dataproduct
}

data "azurerm_resource_group" "private_dns" {
  provider = azurerm.private_dns

  name = var.private_dns_resource_group_name
}

data "azurerm_private_dns_zone" "storage_blob" {
  provider = azurerm.private_dns

  name                = "privatelink.blob.core.windows.net"
  resource_group_name = data.azurerm_resource_group.private_dns.name
}

data "azurerm_private_dns_zone" "storage_dfs" {
  provider = azurerm.private_dns

  name                = "privatelink.dfs.core.windows.net"
  resource_group_name = data.azurerm_resource_group.private_dns.name
}

data "azurerm_private_dns_zone" "vaultcore" {
  provider = azurerm.private_dns

  # Shared by Key Vault and Azure ML/Foundry private endpoints.
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = data.azurerm_resource_group.private_dns.name
}

data "azurerm_private_dns_zone" "azurecr" {
  provider = azurerm.private_dns

  name                = "privatelink.azurecr.io"
  resource_group_name = data.azurerm_resource_group.private_dns.name
}

data "azurerm_private_dns_zone" "azureml_api" {
  provider = azurerm.private_dns

  name                = "privatelink.api.azureml.ms"
  resource_group_name = data.azurerm_resource_group.private_dns.name
}

data "azurerm_private_dns_zone" "azureml_notebooks" {
  provider = azurerm.private_dns

  name                = "privatelink.notebooks.azure.net"
  resource_group_name = data.azurerm_resource_group.private_dns.name
}
