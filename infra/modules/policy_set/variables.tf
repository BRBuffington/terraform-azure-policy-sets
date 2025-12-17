# the terms policy_set and initiative are used interchangeably for Azure policies

variable "management_group_id" {
  type        = string
  description = "The scope at which the policy_set will be defined. Currently this must be the group_id of a management group. Changing this forces a new resource to be created"
  default     = null
}

variable "policy_set_name" {
  type        = string
  description = "Policy policy_set name. Changing this forces a new resource to be created"
}

variable "policy_set_display_name" {
  type        = string
  description = "Policy policy_set display name"
}

variable "policy_set_description" {
  type        = string
  description = "Policy policy_set description"
  default     = ""
}

variable "policy_set_category" {
  type        = string
  description = "The category of the policy_set"
  default     = "GuggenheimPolicy"
}

variable "policy_set_version" {
  type        = string
  description = "The version for this policy_set, defaults to 1.0.0"
  default     = "1.0.0"
}

variable "member_definitions" {
  type        = any
  description = "Policy Defenition resource nodes that will be members of this policy_set"
}

variable "policy_set_metadata" {
  type        = any
  description = "The metadata for the policy policy_set. This is a JSON object representing additional metadata that should be stored with the policy policy_set. Omitting this will default to merge var.policy_set_category and var.policy_set_version"
  default     = null
}

variable "merge_effects" {
  type        = bool
  description = "Should the module merge all member definition effects? Defauls to true"
  default     = true
}

variable "merge_parameters" {
  type        = bool
  description = "Should the module merge all member definition parameters? Defauls to true"
  default     = true
}
