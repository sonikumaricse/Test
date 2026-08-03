resource "azurerm_fabric_capacity" "dataocean_fabric_capacity" {
  name                = local.dataocean_fabric_capacity_name
  resource_group_name = data.azurerm_resource_group.dataocean.name
  location            = local.location
  administration_members = [
    "marcos.antunes@solvay.com",
    "Marcos.Antunes-SLV@solvaySA.onmicrosoft.com",
    "julien.vassallo-ext-slv@solvaySA.onmicrosoft.com",
  ]
  tags = local.fabric_tags

  sku {
    name = "F8"
    tier = "Fabric"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_fabric_capacity" "dataproduct_fabric_capacity" {
  name                = local.dataproduct_fabric_capacity_name
  resource_group_name = data.azurerm_resource_group.dataproduct.name
  location            = local.location
  administration_members = [
    "marcos.antunes@solvay.com",
    "Marcos.Antunes-SLV@solvaySA.onmicrosoft.com",
    "julien.vassallo-ext-slv@solvaySA.onmicrosoft.com",
  ]
  tags = local.fabric_tags

  sku {
    name = "F2"
    tier = "Fabric"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}
