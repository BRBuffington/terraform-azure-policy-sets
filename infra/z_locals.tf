locals {
  # Dynamically get all the Policy Definitions from /policies/definitions folder
  policy_definitions = { for file in fileset("${path.cwd}/policies/definitions", "**") : lower(file) => {
    category  = element(split("/", file), 0)
    full_path = "${path.cwd}/policies/definitions/${file}"
    } if length(regexall(".*.json.*", file)) > 0 # Only load JSON files
    && length(regexall(".*ignore.*", file)) == 0 # Ignore anything with "ignore" on the file name 
  }

  # Dynamically get all the Policy Sets from /policies/sets folder
  policy_sets = { for file in fileset("${path.cwd}/policies/sets", "*") :
    format("%s_%s", trimsuffix(basename(file), ".yml"), var.azure_provider_default.environment_type_alias != "prd" ? "AuditOnly" : "") => merge(
      yamldecode(
        format("%s\n%s",
          try(trimspace(file("${path.cwd}/policies/sets/z_shared.yml")), ""),
          trimspace(file("${path.cwd}/policies/sets/${file}"))
        )
      ),                                                # Load the contents of the YML as HCL/Terraform
    { file_name = trimsuffix(basename(file), ".yml") }) # Add the original file name
    if length(regexall(".*.yml.*", file)) > 0           # Load YML files
    && length(regexall(".*z_shared.yml.*", file)) == 0  # Ignore z_shared.yml
    && length(regexall(".*ignore.*", file)) == 0        # Ignore anything with "ignore" on the file name
  }

  policy_set_custom_non_compliant_messages = {
    for policy_set, policy_values in local.policy_sets : policy_set => {
      for definition_entry, definition_values in policy_values.policies : definition_entry => definition_values.non_compliance_message if try(definition_values.non_compliance_message, null) != null
    }
  }

  policy_set_reference_ids = {
    for policy_set, policy_values in local.policy_sets : policy_set => {
      "results" = keys(policy_values.policies)
    } if policy_values.enabled
  }

  policy_assignments = flatten([for policy_set, policy_values in local.policy_sets : [
    for assignment_name, assignment_values in try(policy_values.assignments, {}) : {
      enabled                       = assignment_values.enabled
      policy_set_name               = policy_set
      assignment_name               = assignment_name
      description                   = try(assignment_values.description, null)
      scope_id                      = assignment_values.scope_id
      exclusion_ids                 = try(assignment_values.exclusion_ids, [])
      overrides                     = try(assignment_values.overrides, [])
      add_log_analytics_contributor = try(policy_values.flags.add_log_analytics_contributor, false)
      exemptions                    = try(assignment_values.exemptions, {})
      policy_reference_ids          = try(local.policy_set_reference_ids[policy_set].results, [])
      assignment_enforcement_mode   = try(assignment_values.assignment_enforcement_mode, var.azure_provider_default.environment_type_alias == "prd" ? true : false)
      skip_role_assignment          = try(assignment_values.skip_role_assignment, var.azure_provider_default.environment_type_alias == "prd" ? false : true)
      skip_remediation              = try(assignment_values.skip_remediation, true)
      re_evaluate_compliance        = try(assignment_values.re_evaluate_compliance, var.azure_provider_default.environment_type_alias == "prd" ? true : false)
    } if policy_values.enabled
  ]])

  policy_assignment_exemptions = flatten([for assignment in local.policy_assignments : [
    for exemption_name, exemption_values in try(assignment.exemptions, {}) : {
      assignment_name                 = assignment.assignment_name
      name                            = exemption_name
      description                     = try(exemption_values.description, null)
      scope_id                        = exemption_values.scope_id
      category                        = try(exemption_values.category, "Waiver")
      policy_definition_reference_ids = try(exemption_values.policy_definition_reference_ids, [])
    } if exemption_values.enabled
  ]])

}