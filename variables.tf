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

variable "ExistingRG" {
  description = "RG name to access existing key vault"
  type        = string
}

variable "ExistingKeyVault" {
  description = "Existing key vault name to get vm password"
  type        = string
}

variable "vnet_name" {
  description = "Base name for the Virtual Network (will be combined with environment and random suffix)"
  type = string
}

variable "subnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_prefixes" {
  type = list(string)
}

variable "admin_username" {
  description = "Virtual Machnine UserName"
  type = string
}