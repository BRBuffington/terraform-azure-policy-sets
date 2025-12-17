variable "azure_provider_default" {
  description = "Contains default provider information"
  type = object({
    subscription_id        = string
    tenant_id              = string
    region                 = string
    region_alias           = string
    environment_type_alias = string
  })
}

variable "policy_sets" {
  default = {}
}