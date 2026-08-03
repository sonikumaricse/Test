resource "azurerm_storage_account" "dataocean" {
  name                              = local.dataocean_storage_account_name
  resource_group_name               = data.azurerm_resource_group.dataocean.name
  location                          = local.location
  account_kind                      = "StorageV2"
  account_tier                      = "Standard"
  account_replication_type          = "LRS"
  access_tier                       = "Hot"
  allow_nested_items_to_be_public   = false
  shared_access_key_enabled         = true
  public_network_access_enabled     = true
  https_traffic_only_enabled        = true
  min_tls_version                   = "TLS1_2"
  is_hns_enabled                    = true
  large_file_share_enabled          = true
  cross_tenant_replication_enabled  = false
  default_to_oauth_authentication   = false
  sftp_enabled                      = false
  dns_endpoint_type                 = "Standard"
  infrastructure_encryption_enabled = false
  queue_encryption_key_type         = "Account"
  table_encryption_key_type         = "Account"
  tags                              = local.always_on_tags

  network_rules {
    default_action = "Deny"
    bypass         = ["None"]
    ip_rules = [
      "90.16.126.158",  # Orange - France
      "172.201.53.15",  # SAP Datasphere - Netherlands
      "20.31.245.142",  # SAP Datasphere - Netherlands
      "20.4.203.111",   # SAP Datasphere - Netherlands
      "51.105.226.76",  # SAP Datasphere - Netherlands
      "165.1.197.51",   # Solvay site / Palo Alto - Portugal
      "20.31.74.16/29", # Fivetran west Europe / Netherlands
    ]

    dynamic "private_link_access" {
      for_each = local.data_ocean_bronze_workspaces

      content {
        endpoint_resource_id = format("/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/Fabric/providers/Microsoft.Fabric/workspaces/%s", private_link_access.value.workspace_id)
        endpoint_tenant_id   = "86b1ce69-0346-4d4d-bc51-10d84f3dd40f"
      }
    }


  }

  lifecycle {
    ignore_changes = [tags]
  }
}

/*
resource "azurerm_storage_account" "machine_learning" {
  name                            = local.machine_learning_storage_account_name
  resource_group_name             = data.azurerm_resource_group.machinelearning.name
  location                        = local.location
  account_kind                    = "StorageV2"
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  access_tier                     = "Hot"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = true
  public_network_access_enabled   = false
  tags                            = local.tags

  lifecycle {
    ignore_changes = [tags]
  }
}
*/
