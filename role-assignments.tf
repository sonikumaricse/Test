// resource "azurerm_role_assignment" "workspace_identity_sap_bw_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.sap_bw_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-sap-bw-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_sap_s4_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.sap_s4_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-sap-s4-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_omp_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.omp_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-omp-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_salesforce_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.salesforce_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-salesforce-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_sapecc_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.sapecc_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-sap-ecc-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_papm_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.papm_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-sap-papm-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_sap_ariba_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.sap_ariba_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-sap-ariba-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }

// resource "azurerm_role_assignment" "workspace_identity_sap_grc_landingzone_reader" {
//   scope                = format("/subscriptions/%s/resourcegroups/%s/providers/Microsoft.Storage/storageAccounts/%s/blobServices/default/containers/%s", var.subscription_id, data.azurerm_resource_group.dataocean.name, local.dataocean_storage_account_name, azurerm_storage_container.sap_grc_landingzone.name)
//   role_definition_name = "Storage Blob Data Reader"
//   principal_id         = data.terraform_remote_state.fabric_preprod_workspaces.outputs.workspaces["do-sap-grc-bronze-nprd"].service_principal_id
//   principal_type       = "ServicePrincipal"
// }
