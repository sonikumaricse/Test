resource "azurerm_private_endpoint" "dataocean_blob" {
  name                          = local.dataocean_blob_private_endpoint_name
  location                      = local.location
  resource_group_name           = data.azurerm_resource_group.network.name
  subnet_id                     = data.azurerm_subnet.platform_private_endpoints.id
  custom_network_interface_name = local.dataocean_blob_private_endpoint_nic_name
  tags                          = local.always_on_tags

  private_service_connection {
    name                           = local.dataocean_blob_private_service_connection_name
    private_connection_resource_id = azurerm_storage_account.dataocean.id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [data.azurerm_private_dns_zone.storage_blob.id]
  }
}

resource "azurerm_private_endpoint" "dataocean_dfs" {
  name                          = local.dataocean_dfs_private_endpoint_name
  location                      = local.location
  resource_group_name           = data.azurerm_resource_group.network.name
  subnet_id                     = data.azurerm_subnet.platform_private_endpoints.id
  custom_network_interface_name = local.dataocean_dfs_private_endpoint_nic_name
  tags                          = local.always_on_tags

  private_service_connection {
    name                           = local.dataocean_dfs_private_service_connection_name
    private_connection_resource_id = azurerm_storage_account.dataocean.id
    is_manual_connection           = false
    subresource_names              = ["dfs"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [data.azurerm_private_dns_zone.storage_dfs.id]
  }
}
