# POLICY DEFINITION MODULE

This module depends on populating `var.policy_category` and `var.policy_name` to correspond with the subfolder containing the policy definition `json` files, expected as `parameters.json` and `rules.json`.

# Roles for diagnostic (situationally assigned to the User Assigned Managed identity for Azure Policy)
* "/providers/microsoft.authorization/roleDefinitions/749f88d5-cbae-40b8-bcfc-e573ddc772fa" Monitoring Contributor
* "/providers/microsoft.authorization/roleDefinitions/92aaf0da-9dab-42b6-94a3-d43ce8d16293" Log Analytics Contributor
# JSON comments ( explain details/reasoning/exceptions for new definitions )
> :bulb: **Note:** Comments for new definitions must be entered in the README.md due to terraform detecting in-line comments in JSON as terraform changes

* definitions
  * Diagnostics
    * GPN_Configure Diagnostic Settings for SQL Databases to Log Analytics Workspace.json
      * NOTE - "BATCH_COMPLETED_GROUP has been removed from the list of diagnostic logs collected due to excessive amount of logs being sent daily (few GBs/day). We are not capturing this audit information on-prem either."
    * GPN_Configure Diagnostic Settings for ACR to Log Analytics Workspace.json
      * added 10/18/2023 to landing zones DeployIfNotExists
    * GPN_Configure Diagnostic Settings for Storage Accounts to Log Analytics Workspace
      * added 10/27/2023 to develop > will promote to main
    * GPN_Configure Diagnostic Settings for SQL Elastic Pools to Log Analytics Workspace
      * added 11/07/2023 to develop > will promote to main
    * GPN_Configure Diagnostic Settings for AKV to Log Analytics Workspace
      * add 11/24/2023 to develop > will promote to main
      * 02/13/2024 - Migrating Policy Set/Assignment from Landing Zones to GuggenheimPartners management group for global remediation of AKV diagnostics
    * GPN_Configure Diagnostic Settings for ADF to Log Analytics Workspace
      * add 11/24/2023 to develop > will promote to main
    * GPN_Configure Diagnostic Settings for Function Apps to Log Analytics Workspace
      * add 11/24/2023 to develop > will promote to main
    * GPN_Configure Diagnostic Settings for Synapse Workspace to Log Analytics Workspace
      * add 12/12/2023 to develop > will promote to main
    * GPN_Configure Diagnostic Settings for Spark Pools to Log Analytics Workspace
      * add 12/12/2023 to develop > will promote to main
    * GPN_Configure Diagnostic Settings for Load Balancer to Log Analytics Workspace
      * add 01/23/2024 to develop > promotion to main pending
    * GPN_Configure Diagnostic Settings for Network Interfaces to Log Analytics Workspace
      * add 01/23/2024 to develop > promotion to main pending
    * GPN_Configure Diagnostic Settings for AKS to Log Analytics Workspace
      * add 01/23/2024 to develop > promotion to main pending
    * GPN_Configure Diagnostic Settings for Virtual Machines to Log Analytics Workspace
      * add 01/23/2024 to develop > promotion to main pending
    * GPN_Configure Diagnostic Settings for VMSS to Log Analytics Workspace
      * add 01/23/2024 to develop > promotion to main pending
    * GPN_Configure Diagnostic Settings for App Service to Log Analytics Workspace
      * add 02/28/2024 to develop
    * GPN_Configure Diagnostic Settings for App Service Plan to Log Analytics Workspace
      * add 02/28/2024 to develop
    * GPN_Configure Diagnostic Settings for App Service App Slots to Log Analytic Workspace
      * add 02/28/2024 to develop
    * GPN_Configure Diagnostic Settings for App Insights to Log Analytics Workspace
      * add 02/28/2024 to develop
    * GPN_Configure Diagnostic Settings for Public IP to Log Analytics Workspace
      * add 02/28/2024 to develop
    * GPN_Configure Diagnostic Settings for Event Grid Custom Topic to Log Analytics Workspace
      * add 03/07/2024 to develop
    * GPN_Configure Diagnostic Settings for Event Grid System Topic to Log Analytics Workspace
      * add 03/07/2024 to develop
    * GPN_Configure Diagnostic Settings for Event Hub to Log Analytics Workspace
      * add 03/07/2024 to develop
    * GPN_Configure Diagnostic Settings for VNET to Log Analytics Workspace
      * add 04/02/2024 to develop
    * GPN_Configure Diagnostic Settings for NSG to Log Analytics Workspace
      * add 04/02/2024 to develop

  * Security Initiative
    * GPN_Enforce Storage Account Min TLS1_2.json
      * added 10/24/2023 to landing zones Audit Effect
      * 8/14/2024 remove the storage account TLS policy file
    * GPN_Configure Azure Defender Microsoft Vulnerability Assessment on Azure Virtual Machines
      * added 01/25/2024 to develop > promoted to main
    * GPN_Configure Azure Defender Microsoft Vulnerability Assessment on Azure Virtual Machines
      * added 02/2/2024 to main for rg-mdmpbi-prd-eus2 and rg-policytest-sb RG
      * 3/4/2024 Removed the VA temp policy set (GPS_TMP_VA_Testing)
      * 3/4/2024 Changed the policy set prd effect to deployifnotexist in Landing Zone set
      * 3/19/2024 Added to GP managemnt group set and exclusion for Sandbox External Security subscription
      * 3/19/2024 removed it from landing zone set
    * GPN_Configure Diagnostic Settings for Front Doors to Event Hub Global
      * 03/22/2024 to develop
      * Front door is a global service, not regional so this policy is not region specific
      * Policy and set entry removed on 10/28/2024
    * GPN_Configure Diagnostic Settings for CDN profiles to Event Hub Global
      * Seperated CDN from front door.
      * Policy and set entry removed on 10/28/2024
      * 04/15/2024 to develop > promoted to main
      * CDN Profile is a global service, not regional so this policy is not region specific
    * GPN_Configure Diagnostic Settings for Key Vault to Event Hub East US2
      * 04/19/2024 to develop> promoted to main
    * GPN_Configure Diagnostic Settings for Key Vault to Event Hub Central US
      * 04/19/2024 to develop> promoted to main
    * GPN_Configure Diagnostic Settings for Storage account to Event Hub EUS2
      * 05/02/2024 to develop
      * 05/08/2024 remove storageread and storagelogs write
    * GPN_Configure Diagnostic Settings for Storage account to Event Hub CUS
      * 05/02/2024 to develop
      * 05/08/2024 remove storageread and storagelogs write
    * GPN_Configure Defender Continuous Export to EUS2 Event Hub
      * 06/13/2024 to develop
    * GPN_Configure Diagnostic Settings for function and logic apps to Event Hub East US2
      * 07/03/2024  to develop> promoted to main
      * 08/28/2024 Remove this policy
    * GPN_Configure Diagnostic Settings for function and logic apps to Event Hub Central US
      * 07/03/2024 to develop> promoted to main
      * 08/28/2024 Remove this policy
  
  * MONITORING POLICY INITIATIVES
    * Promoted to Guggenheim Partners MG 08/13/2024
    * Add Monitoring Folder
    * GPN_Configure Linux virtual machines to run Azure Monitor Agent using system-assigned managed identity.json
      * https://learn.microsoft.com/en-us/azure/azure-monitor/agents/azure-monitor-agent-extension-versions
    * GPN_Configure Windows virtual machines to run Azure Monitor Agent using system-assigned managed identity.json
    * GPN_Linux Arc-enabled machines should have Azure Monitor Agent installed.json
    * GPN_Windows Arc-enabled machines should have Azure Monitor Agent installed.json
    * Add Assignment to IT-MGMT-TST Subscription for testing of AMA deployment
      * 08/07/2024 feature/addAMADeployDefinition
    * Bug fix - 08/15/2024 - extension automatic upgrade for Azure stagger release of new versions across regions to prevent global outage.  Changed extension version of AMA to 1.28.2 for Windows and 1.31.1 for Linux to have default state matching for EUS2 and CUS.  Versions deployed were not available yet in CUS.
    * Bug fix - Azure known bug, although extension lookup via get-azvmextensionimage shows results like 1.31.1 for version, only 2 decimal places are supported > bug https://github.com/hashicorp/terraform-provider-azurestack/issues/125


> :bulb: **Note:** More information on Policy Defenition Structure [can be found here](https://docs.microsoft.com/en-us/azure/governance/policy/concepts/definition-structure)

<!-- BEGIN_TF_DOCS -->
<!-- Automatically generated by terraform-docs. Do not manually adjust between the BEGIN_TF_DOCS and END_TF_DOCS lines. -->


## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | n/a |

## Resources

| Name | Type |
|------|------|
| [azurerm_policy_definition.def](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/policy_definition) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_display_name"></a> [display\_name](#input\_display\_name) | Display Name to be used for this policy | `string` | `""` | no |
| <a name="input_file_path"></a> [file\_path](#input\_file\_path) | The filepath to the custom policy. Omitting this assumes the policy is located in the module library | `any` | `null` | no |
| <a name="input_management_group_id"></a> [management\_group\_id](#input\_management\_group\_id) | The management group scope at which the policy will be defined. Defaults to current Subscription if omitted. Changing this forces a new resource to be created. | `string` | `null` | no |
| <a name="input_policy_category"></a> [policy\_category](#input\_policy\_category) | The category of the policy, when using the module library this should correspond to the correct category folder under /policies/var.policy\_category | `string` | `null` | no |
| <a name="input_policy_description"></a> [policy\_description](#input\_policy\_description) | Policy definition description | `string` | `""` | no |
| <a name="input_policy_metadata"></a> [policy\_metadata](#input\_policy\_metadata) | The metadata for the policy definition. This is a JSON object representing additional metadata that should be stored with the policy definition. Omitting this will fallback to meta in the definition or merge var.policy\_category and var.policy\_version | `any` | `null` | no |
| <a name="input_policy_mode"></a> [policy\_mode](#input\_policy\_mode) | The policy mode that allows you to specify which resource types will be evaluated, defaults to All. Possible values are All and Indexed | `string` | `null` | no |
| <a name="input_policy_name"></a> [policy\_name](#input\_policy\_name) | Name to be used for this policy, when using the module library this should correspond to the correct category folder under /policies/policy\_category/policy\_name. Changing this forces a new resource to be created. | `string` | `""` | no |
| <a name="input_policy_parameters"></a> [policy\_parameters](#input\_policy\_parameters) | Parameters for the policy definition. This field is a JSON object that allows you to parameterise your policy definition. Omitting this assumes the parameters are located in /policies/var.policy\_category/var.policy\_name.json | `any` | `null` | no |
| <a name="input_policy_rule"></a> [policy\_rule](#input\_policy\_rule) | The policy rule for the policy definition. This is a JSON object representing the rule that contains an if and a then block. Omitting this assumes the rules are located in /policies/var.policy\_category/var.policy\_name.json | `any` | `null` | no |
| <a name="input_policy_version"></a> [policy\_version](#input\_policy\_version) | The version for this policy, if different from the one stored in the definition metadata, defaults to 1.0.0 | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_definition"></a> [definition](#output\_definition) | The combined Policy Definition resource node |
| <a name="output_id"></a> [id](#output\_id) | The Id of the Policy Definition |
| <a name="output_metadata"></a> [metadata](#output\_metadata) | The metadata of the Policy Definition |
| <a name="output_name"></a> [name](#output\_name) | The name of the Policy Definition |
| <a name="output_parameters"></a> [parameters](#output\_parameters) | The parameters of the Policy Definition |
| <a name="output_rules"></a> [rules](#output\_rules) | The rules of the Policy Definition |
<!-- END_TF_DOCS -->