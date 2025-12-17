module "policy_definitions" {
  source   = "./modules/definition"
  for_each = local.policy_definitions

  policy_name         = random_uuid.definitions[each.key].result
  policy_category     = each.value.category
  file_path           = each.value.full_path
  management_group_id = "/providers/Microsoft.Management/managementGroups/d5d0ef4c-8c87-491e-b1ae-1fdd58c4f3e2" # GuggenheimPartners MG
}

module "policy_sets" {
  source   = "./modules/policy_set"
  for_each = { for set_name, set_values in local.policy_sets : set_name => set_values if set_values.enabled }

  policy_set_name         = random_uuid.sets[each.key].result
  policy_set_display_name = format("%s%s", each.value.display_name, var.azure_provider_default.environment_type_alias != "prd" ? "_AuditOnly" : "")
  policy_set_description  = each.value.description
  policy_set_version      = each.value.version
  management_group_id     = "/providers/Microsoft.Management/managementGroups/d5d0ef4c-8c87-491e-b1ae-1fdd58c4f3e2" # GuggenheimPartners MG

  member_definitions = [
    for definition_entry, definition_values in each.value.policies : {
      ref_id      = definition_entry
      id          = module.policy_definitions[lower(definition_values.json_file)].id
      name        = module.policy_definitions[lower(definition_values.json_file)].name
      policy_rule = module.policy_definitions[lower(definition_values.json_file)].definition.policy_rule
      parameters = merge(
        try(definition_values.parameter_values[lower(var.azure_provider_default.environment_type_alias)], { "effect" = "Audit" }),
        try(definition_values.parameter_values["common"], {})
      )
    } if definition_values.enabled
  ]

  depends_on = [module.policy_definitions]
}

module "policy_assignments" {
  source   = "./modules/policy_set_assignment"
  for_each = { for assignments in local.policy_assignments : assignments.assignment_name => assignments if assignments.enabled }

  assignment_name             = random_string.assignment[each.key].result
  assignment_display_name     = format("%s%s", each.key, var.azure_provider_default.environment_type_alias != "prd" ? "_AuditOnly" : "")
  assignment_description      = each.value.description
  assignment_scope            = each.value.scope_id
  assignment_not_scopes       = each.value.exclusion_ids
  assignment_enforcement_mode = each.value.assignment_enforcement_mode

  initiative           = module.policy_sets[each.value.policy_set_name].policy_set
  policy_reference_ids = each.value.policy_reference_ids

  skip_role_assignment   = each.value.skip_role_assignment
  skip_remediation       = each.value.skip_remediation
  re_evaluate_compliance = each.value.re_evaluate_compliance

  identity_id           = azurerm_user_assigned_identity.this[each.value.policy_set_name].id
  identity_principal_id = azurerm_user_assigned_identity.this[each.value.policy_set_name].principal_id

  non_compliance_messages = local.policy_set_custom_non_compliant_messages[each.value.policy_set_name]
  overrides               = each.value.overrides

  depends_on = [module.policy_sets]
}


module "policy_assignment_exemptions" {
  source   = "./modules/exemption"
  for_each = { for exemptions in local.policy_assignment_exemptions : "${exemptions.assignment_name}-${exemptions.name}" => exemptions }

  name                 = each.value.name
  display_name         = each.value.name
  description          = each.value.description
  scope                = each.value.scope_id
  policy_assignment_id = module.policy_assignments[each.value.assignment_name].id
  exemption_category   = each.value.category

  policy_definition_reference_ids = each.value.policy_definition_reference_ids
}


# Add UAMI RBAC to Log Analytics workspace (Defaults to NO, required by diagnostic settings or any logging configurations) and eventhubs
resource "azurerm_role_assignment" "log_analytics" {
  for_each = { for assignments in local.policy_assignments : assignments.assignment_name => assignments if assignments.enabled && assignments.add_log_analytics_contributor }

  scope                            = "/subscriptions/d952b48a-3183-48cf-8a23-8c6f7f5a302f/resourcegroups/rg-mgmt-prd-eus02/providers/microsoft.operationalinsights/workspaces/law-default-eus02"
  role_definition_name             = "Log Analytics Contributor"
  principal_id                     = azurerm_user_assigned_identity.this[each.value.policy_set_name].principal_id
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "eventhub_eus2" {
  for_each = { for assignments in local.policy_assignments : assignments.assignment_name => assignments if assignments.enabled && assignments.add_log_analytics_contributor }

  scope                            = "/subscriptions/d952b48a-3183-48cf-8a23-8c6f7f5a302f/resourceGroups/rg-evhns-prd-eus2/providers/Microsoft.EventHub/namespaces/evhns-splunkint-prd-eus2"
  role_definition_name             = "Azure Event Hubs Data Sender"
  principal_id                     = azurerm_user_assigned_identity.this[each.value.policy_set_name].principal_id
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "eventhub_cus" {
  for_each = { for assignments in local.policy_assignments : assignments.assignment_name => assignments if assignments.enabled && assignments.add_log_analytics_contributor }

  scope                            = "/subscriptions/d952b48a-3183-48cf-8a23-8c6f7f5a302f/resourceGroups/rg-evhns-prd-cus/providers/Microsoft.EventHub/namespaces/evhns-splunkint-prd-cus"
  role_definition_name             = "Azure Event Hubs Data Sender"
  principal_id                     = azurerm_user_assigned_identity.this[each.value.policy_set_name].principal_id
  skip_service_principal_aad_check = true
}