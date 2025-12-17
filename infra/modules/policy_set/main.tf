resource "azurerm_policy_set_definition" "set" {
  name         = var.policy_set_name
  display_name = var.policy_set_display_name
  description  = var.policy_set_description
  policy_type  = "Custom"

  management_group_id = var.management_group_id
  metadata            = jsonencode(local.metadata)

  dynamic "policy_definition_reference" {
    for_each = [for d in var.member_definitions : {
      id         = d.id
      ref_id     = coalesce(try(d.ref_id, null), replace(substr(title(replace(d.name, "/-|_|\\s/", " ")), 0, 60), "/\\s/", ""))
      parameters = try(d.parameters, {})
      groups     = try(d.groups, null)
    }]

    content {
      policy_definition_id = policy_definition_reference.value.id
      reference_id         = policy_definition_reference.value.ref_id
      parameter_values = length(policy_definition_reference.value.parameters) > 0 ? jsonencode({
        for k, v in policy_definition_reference.value.parameters : k => {
          value = v
        }
      }) : null
      policy_group_names = policy_definition_reference.value.groups
    }
  }

  timeouts {
    read = "10m"
  }
}