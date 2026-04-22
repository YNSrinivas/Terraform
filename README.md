# Terraform Azure Deployment (Resource Group + Key Vault)

This project provisions Azure infrastructure using Terraform:

* Resource Group
* Key Vault
* Role Assignment (RBAC)

It uses:

* Modular structure
* Dynamic naming (environment + random suffix)
* Remote backend (optional)

---

# 📦 Prerequisites

## 1. Install Terraform CLI

Download and install Terraform from:
👉 https://developer.hashicorp.com/terraform/downloads

Verify installation:

```bash
terraform -version
```

---

## 2. Install Azure CLI

Download:
👉 https://learn.microsoft.com/en-us/cli/azure/install-azure-cli

Verify:

```bash
az version
```

---

## 3. Login to Azure

```bash
az login
```

Set subscription (if multiple):

```bash
az account set --subscription "<SUBSCRIPTION_ID>"
```

---

# 🔐 Environment Setup

Terraform uses Azure credentials from CLI login.

(Optional: Service Principal for CI/CD)

```bash
az ad sp create-for-rbac --name "terraform-sp" --role="Contributor"
```

Export environment variables:

```bash
export ARM_CLIENT_ID="xxxx"
export ARM_CLIENT_SECRET="xxxx"
export ARM_SUBSCRIPTION_ID="xxxx"
export ARM_TENANT_ID="xxxx"
```

---

# 📁 Project Structure

```text
terraform-azure/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── provider.tf
├── backend.tf
│
├── modules/
│   ├── resource_group/
│   └── key_vault/
```

---

# ⚙️ Backend Configuration (Remote State)

Example: Azure Storage backend

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-backend"
    storage_account_name = "tfstate12345"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
```

👉 Create backend resources manually before `terraform init`

---

# 🚀 Deployment Steps

## Step 1: Initialize Terraform

```bash
terraform init
```

👉 Downloads providers & configures backend

---

## Step 2: Validate Configuration

```bash
terraform validate
```

---

## Step 3: Format Code (Optional)

```bash
terraform fmt
```

---

## Step 4: Plan Deployment

```bash
terraform plan -var-file="terraform.tfvars"
```

👉 Shows what will be created/changed

---

## Step 5: Apply Changes

```bash
terraform apply -var-file="terraform.tfvars"
```

👉 Type `yes` to confirm

---

## Step 6: Destroy Resources (Cleanup)

```bash
terraform destroy -var-file="terraform.tfvars" -backend-config="backend-dev.tfvars"
```

---

# 📄 terraform.tfvars Example

```hcl
environment  = "dev"
location     = "East US"

rg_name      = "rg"
kv_name      = "kv"

tenant_id    = "xxxxx-xxxxx"
principal_id = "xxxxx-xxxxx"
```

---

# 🧠 Naming Convention

Resources are created using:

```text
<environment>-<random>-<resource>
```

Example:

```
dev-a1b2-rg
dev-a1b2-kv
```

---

# 🔐 State File (Important)

* Stored locally → `terraform.tfstate`
* Remote backend → Azure Storage (recommended)
* Contains real infrastructure details

⚠️ Never commit state file to Git

---

# 🔄 Useful Terraform Commands

```bash
terraform init
terraform plan
terraform apply
terraform destroy
terraform validate
terraform fmt
terraform show
```

---

# ⚠️ Best Practices

* Use modules for reusable code
* Use remote backend for state management
* Do not hardcode secrets
* Use variables and tfvars
* Avoid unnecessary `depends_on`

---

# 🎯 Interview Notes

* Terraform is declarative IaC tool
* Uses state file to track resources
* Supports modular and reusable design
* Can manage multiple environments dynamically

---

# ✅ Summary

This project demonstrates:

* Modular Terraform design
* Azure resource provisioning
* Dynamic naming strategy
* Environment-based deployment
* Backend state management

---
