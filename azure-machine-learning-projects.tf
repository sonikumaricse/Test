// module "aml_dplat_preprod" {
//   source = "../modules/azure-machine-learning-project"

//   providers = {
//     azurerm.private_dns = azurerm.private_dns
//   }

//   team_code   = "dplat"
//   environment = "ppr"
//   location    = local.location

//   region_short   = local.region_short
//   workload       = local.workload_code
//   platform       = local.platform_code
//   resource_index = local.resource_index

//   machine_learning_resource_group_name = local.resource_group_names.machinelearning
//   security_resource_group_name         = local.resource_group_names.security

//   # Persona-based RBAC examples for preproduction.
//   # Uncomment and replace with real Entra ID group display names when access is approved.
//   # data_scientists_group_name = "GRP-DATA-AZUREML-DATASCIENTIST-PREPROD"
//   # ml_engineers_group_name    = "GRP-DATA-AZUREML-MLENGINEER-PREPROD"
//   # operations_group_name      = "GRP-DATA-AZUREML-OPERATIONS-PREPROD"
//   # admins_group_name          = "GRP-DATA-AZUREML-ADMINS-PREPROD"

//   # Explicit RBAC override example.
//   # Use this only when the predefined persona bundles are not sufficient.
//   security_groups = {
//     ml_engineers = {
//       display_name = "GRP-DATA-AZUREML-MLENGINEER-PREPROD"
//       roles = [
//         "Contributor",
//         "Storage Blob Data Contributor",
//         "Key Vault Secrets User",
//         "AcrPull",
//       ]
//     }
//     operations = {
//       display_name = "GRP-DATA-AZUREML-OPERATIONS-PREPROD"
//       roles = [
//         "Reader",
//         "Storage Blob Data Reader",
//         "Key Vault Reader",
//         "Log Analytics Reader",
//         "Contributor",
//       ]
//     }
//   }

//   tags = local.tags
// }
