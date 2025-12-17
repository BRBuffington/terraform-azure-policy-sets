Connect-AzAccount -Identity
$policyAssignmentId = "/providers/Microsoft.Management/managementGroups/SOMETHING/providers/Microsoft.Authorization/policyAssignments/SOMETHING"
$DefinitionSetID = "/providers/Microsoft.Management/managementGroupsSOMETHING/providers/Microsoft.Authorization/policySetDefinitions/SOMETHING"
$PolicyDefinitions = (Get-AzPolicySetDefinition -ResourceId $DefinitionSetID).Properties.PolicyDefinitions
$subs = Get-AzSubscription 
ForEach ($sub in $subs) {
    if ($sub.Name -like "SOMETHING*") {
        Set-AzContext -SubscriptionId $sub.Id 
        ForEach ($policyDefinition in $PolicyDefinitions) {

                $name =  "$(Get-Date -UFormat "%m-%d-%Y")-$(Get-Random -minimum 100 -maximum 999)-remediation"
                Start-AzPolicyRemediation -PolicyAssignmentId $policyAssignmentId -PolicyDefinitionReferenceId $policyDefinition.policyDefinitionReferenceId -Name $name -ResourceDiscoveryMode ReEvaluateCompliance
        }   
    }
}  