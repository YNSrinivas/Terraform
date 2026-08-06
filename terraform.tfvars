environment      = "dev"
location         = "East US"

rg_name          = "rg"
kv_name          = "kv"

tenant_id        = "07137e40-a13c-4e6f-a005-5dfa6ae80533"
principal_id     = "f3d422eb-a927-4bd8-a452-88af3217bf81"

ExistingKeyVault = "WorkloadKeyvault"
ExistingRG       = "WorkloadRG"

vnet_name        = "vnet"

subnet_name = "subnet"

address_space = [
  "10.0.0.0/16"
]

subnet_prefixes = [
  "10.0.1.0/24"
]

admin_username   = "azureuser"
