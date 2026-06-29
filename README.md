# Azure Terraform Hands-On Project

A small Azure project to practice Terraform on a free Azure account. It creates:

- Azure Resource Group
- Azure Storage Account
- Azure App Service Plan (Free tier)
- Azure App Service

## Prerequisites

- Terraform installed
- Azure CLI installed
- Azure subscription active and linked to the free account

## Quick Start

1. Login to Azure:
   ```bash
   az login
   az account set --subscription "<your-subscription-name-or-id>"
   ```

2. Initialize Terraform:
   ```bash
   terraform init
   ```

3. Preview the deployment:
   ```bash
   terraform plan
   ```

4. Apply the deployment:
   ```bash
   terraform apply
   ```

5. Destroy resources when done to avoid using the free quota:
   ```bash
   terraform destroy
   ```

## Notes

- The app service uses the Free (`F1`) tier.
- Change `prefix` or `location` in `variables.tf` if needed.
- For a real project, add a remote backend and limit resource names for naming rules.

