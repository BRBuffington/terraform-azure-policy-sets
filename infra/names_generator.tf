resource "random_uuid" "definitions" {
  for_each = local.policy_definitions
}

resource "random_uuid" "sets" {
  for_each = { for set_name, set_values in local.policy_sets : set_name => set_values.enabled if set_values.enabled }
}

resource "random_string" "assignment" {
  for_each = { for assignments in local.policy_assignments : assignments.assignment_name => assignments if assignments.enabled }
  length   = 24
  special  = false
  numeric  = false
  upper    = false
}
