variable "environment" {
  description = "Deployment environment (e.g., dev, qa, prod)"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be deployed"
  type        = string
}

variable "rg_name" {
  description = "Base name for the Resource Group (will be combined with environment and random suffix)"
  type        = string
}

variable "kv_name" {
  description = "Base name for the Key Vault (will be combined with environment and random suffix)"
  type        = string
}

variable "tenant_id" {
  description = "Azure Active Directory Tenant ID"
  type        = string
}

variable "principal_id" {
  description = "Object ID of the user or service principal for role assignment"
  type        = string
}