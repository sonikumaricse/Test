provider "azurerm" {
  features {
    key_vault {
      recover_soft_deleted_key_vaults = false
    }
  }
  resource_provider_registrations = "none"

  subscription_id = var.subscription_id
  storage_use_azuread = true
}

provider "azurerm" {
  alias = "private_dns"

  features {}
  resource_provider_registrations = "none"

  subscription_id = var.private_dns_subscription_id
}
