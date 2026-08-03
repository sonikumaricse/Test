locals {
  # ---------------------------------------------------------------------------
  # Base variables & naming codes
  # ---------------------------------------------------------------------------

  environment_code = var.environment_code
  env_code         = var.environment_tag
  name_env_code    = var.name_environment_tag
  shared_env_code  = var.shared_environment_tag
  region_short     = var.region_short
  location         = var.location
  workload_code    = var.workload_tag
  platform_code    = var.platform_tag
  resource_index   = "01"

  name_prefix         = format("%s-%s-%s-%s", local.region_short, local.workload_code, local.name_env_code, local.platform_code)
  fabric_name_prefix  = format("%sdtdata%s", local.region_short, local.name_env_code)
  storage_name_prefix = format("%sdt%s", local.region_short, local.name_env_code)
  org_code            = element(split("-", local.workload_code), 0)
  coe_code            = element(split("-", local.workload_code), 1)

  # ---------------------------------------------------------------------------
  # Tags
  # ---------------------------------------------------------------------------

  common_tags = {
    AppName            = var.app_name
    Owner              = var.owner_name
    OwnerEmail         = var.owner_email
    "SBS Project Code" = var.sbs_project_code
    Lifecycle          = var.lifecycle_tag
    EndDate            = var.end_date
    IaC                = var.iac_tag
  }

  tags = merge(local.common_tags, {
    Environment = local.environment_code
  })

  fabric_tags = merge(local.tags, {
    "Working Hours" = var.working_hours_fabric_tag
  })

  always_on_tags = merge(local.tags, {
    "Working Hours" = var.working_hours_always_on_tag
  })

  # ---------------------------------------------------------------------------
  # Resource Groups
  # ---------------------------------------------------------------------------

  resource_group_names = {
    network         = format("rg-%s-%s-%s-%s-network-%s", local.region_short, local.workload_code, local.shared_env_code, local.platform_code, local.resource_index)
    management      = format("rg-%s-%s-%s-%s-management-%s", local.region_short, local.workload_code, local.shared_env_code, local.platform_code, local.resource_index)
    apigateway      = format("rg-%s-%s-%s-%s-apigateway-%s", local.region_short, local.workload_code, local.shared_env_code, local.platform_code, local.resource_index)
    security        = format("rg-%s-security-%s", local.name_prefix, local.resource_index)
    automation      = format("rg-%s-automation-%s", local.name_prefix, local.resource_index)
    dataocean       = format("rg-%s-dataocean-%s", local.name_prefix, local.resource_index)
    selfservice     = format("rg-%s-selfservice-%s", local.name_prefix, local.resource_index)
    machinelearning = format("rg-%s-machinelearning-%s", local.name_prefix, local.resource_index)
    dataproduct     = format("rg-%s-dataproduct-%s", local.name_prefix, local.resource_index)
    datagateway     = format("rg-%s-datagateway-%s", local.name_prefix, local.resource_index)
  }

  # ---------------------------------------------------------------------------
  # Managed Identities
  # ---------------------------------------------------------------------------

  automation_identity_name = format("uami-%s-%s", local.name_prefix, local.resource_index)

  # ---------------------------------------------------------------------------
  # Logic Apps
  # ---------------------------------------------------------------------------

  logic_app_names = {
    pause_capacity         = format("logic-%s-pausecapa-%s", local.name_prefix, local.resource_index)
    start_capacity         = format("logic-%s-startcapa-%s", local.name_prefix, local.resource_index)
    pause_capacity_weekend = format("logic-%s-pausecapawe-%s", local.name_prefix, local.resource_index)
  }

  # ---------------------------------------------------------------------------
  # Fabric Capacities
  # ---------------------------------------------------------------------------

  dataocean_fabric_capacity_name   = format("fabcap%sdataocean%s", local.fabric_name_prefix, local.resource_index)
  dataproduct_fabric_capacity_name = format("fabcap%sdataproduct%s", local.fabric_name_prefix, local.resource_index)

  # ---------------------------------------------------------------------------
  # Storage Accounts
  # ---------------------------------------------------------------------------

  dataocean_storage_account_name = format("stor%sdataocean%s", local.storage_name_prefix, local.resource_index)

  dataocean_blob_private_endpoint_name           = format("storaccpep-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "dataoceanblob", local.resource_index)
  dataocean_blob_private_endpoint_nic_name       = format("nic-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "dataoceanblob", local.resource_index)
  dataocean_blob_private_service_connection_name = format("psc-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "dataoceanblob", local.resource_index)
  dataocean_dfs_private_endpoint_name            = format("storaccpep-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "dataoceandfs", local.resource_index)
  dataocean_dfs_private_endpoint_nic_name        = format("nic-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "dataoceandfs", local.resource_index)
  dataocean_dfs_private_service_connection_name  = format("psc-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "dataoceandfs", local.resource_index)

  # ---------------------------------------------------------------------------
  # Azure Machine Learning
  # ---------------------------------------------------------------------------

  // ml_app_code                                   = "dp"
  // machine_learning_workspace_name               = format("azml-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.env_code, local.ml_app_code, local.resource_index)
  // machine_learning_compute_cluster_name         = format("mlc-%s-cpu-%s", local.storage_name_prefix, local.resource_index)
  // machine_learning_user_assigned_identity_name  = format("uami-%s-%s-azml-%s", local.region_short, local.workload_code, local.env_code, local.resource_index)
  // machine_learning_storage_account_name         = format("storacc%s%s%sdp%s", local.region_short, replace(local.workload_code, "-", ""), local.env_code, local.resource_index)
  // machine_learning_key_vault_name               = format("kv-%s-%s-dp-%s", local.region_short, local.env_code, local.resource_index)
  // machine_learning_log_analytics_workspace_name = format("law-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.env_code, local.ml_app_code, local.resource_index)
  // machine_learning_application_insights_name    = format("appins-%s-%s", local.name_prefix, local.resource_index)
  // machine_learning_container_registry_name      = format("acr%s%s%sdp%s", local.region_short, replace(local.workload_code, "-", ""), local.env_code, local.resource_index)

  // machine_learning_workspace_private_endpoint_name           = format("azmlpep-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "azmlworkspace", local.resource_index)
  // machine_learning_workspace_private_endpoint_nic_name       = format("nic-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "azmlworkspace", local.resource_index)
  // machine_learning_workspace_private_service_connection_name = format("psc-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "azmlworkspace", local.resource_index)

  // machine_learning_storage_private_endpoint_name           = format("storaccpep-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlblob", local.resource_index)
  // machine_learning_storage_private_endpoint_nic_name       = format("nic-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlblob", local.resource_index)
  // machine_learning_storage_private_service_connection_name = format("psc-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlblob", local.resource_index)

  // machine_learning_keyvault_private_endpoint_name           = format("kvpep-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlkv", local.resource_index)
  // machine_learning_keyvault_private_endpoint_nic_name       = format("nic-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlkv", local.resource_index)
  // machine_learning_keyvault_private_service_connection_name = format("psc-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlkv", local.resource_index)

  // machine_learning_acr_private_endpoint_name           = format("acrpep-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlacr", local.resource_index)
  // machine_learning_acr_private_endpoint_nic_name       = format("nic-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlacr", local.resource_index)
  // machine_learning_acr_private_service_connection_name = format("psc-%s-%s-%s-%s-%s-%s", local.region_short, local.org_code, local.coe_code, local.name_env_code, "mlacr", local.resource_index)


}
