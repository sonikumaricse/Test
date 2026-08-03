resource "azurerm_user_assigned_identity" "automation" {
  name                = local.automation_identity_name
  resource_group_name = data.azurerm_resource_group.automation.name
  location            = local.location
  tags                = local.always_on_tags

  lifecycle {
    ignore_changes = [tags]
  }
}


