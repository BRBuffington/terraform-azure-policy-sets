output "id" {
  description = "The Id of the Policy Set Definition"
  value       = local.policy_set_id
}

output "name" {
  description = "The name of the Policy Set Definition"
  value       = var.policy_set_name
}

# output "parameters" {
#   description = "The combined parameters of the Policy Set Definition"
#   value       = local.parameters
# }

output "metadata" {
  description = "The metadata of the Policy Set Definition"
  value       = local.metadata
}

output "role_definition_ids" {
  description = "Role definition IDs for remediation"
  value       = local.all_role_definition_ids
}

output "policy_set" {
  description = "The combined Policy Set resource node"
  value = {
    id                  = local.policy_set_id
    name                = var.policy_set_name
    display_name        = var.policy_set_display_name
    description         = var.policy_set_description
    management_group_id = var.management_group_id
    #parameters                  = local.parameters
    metadata                    = jsonencode(local.metadata)
    policy_definition_reference = azurerm_policy_set_definition.set.policy_definition_reference
    role_definition_ids         = local.all_role_definition_ids
  }
}