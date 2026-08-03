resource "azurerm_storage_container" "sap_bw_landingzone" {
  name                  = "sap-bw-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "sap_s4_landingzone" {
  name                  = "sap-s4-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "omp_landingzone" {
  name                  = "omp-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "sfc_landingzone" {
  name                  = "sfc-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "salesforce_landingzone" {
  name                  = "salesforce-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "sapecc_landingzone" {
  name                  = "sapecc-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "papm_landingzone" {
  name                  = "papm-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "sap_ariba_landingzone" {
  name                  = "sap-ariba-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "convergence_landingzone" {
  name                  = "convergence-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "sap_grc_landingzone" {
  name                  = "sap-grc-landingzone"
  storage_account_id    = azurerm_storage_account.dataocean.id
  container_access_type = "private"
}
