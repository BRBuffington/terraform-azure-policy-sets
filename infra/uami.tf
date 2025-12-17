resource "azurerm_resource_group" "this" {
  name     = lower("rg-azurepolicy-${var.azure_provider_default.environment_type_alias}-${var.azure_provider_default.region_alias}")
  location = var.azure_provider_default.region
}

# Create a User-Assigned Managed Identity for each policy set (1 for TST and 1 for PRD)
resource "azurerm_user_assigned_identity" "this" {
  for_each = { for set_name, set_values in local.policy_sets : set_name => set_values if set_values.enabled }

  name = lower(format("%s-%s-%s-%s", "uami", replace(each.value.file_name, "_", ""), var.azure_provider_default.environment_type_alias, var.azure_provider_default.region_alias))

  resource_group_name = azurerm_resource_group.this.name
  location            = var.azure_provider_default.region

  depends_on = [module.policy_sets]
}