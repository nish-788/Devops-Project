# DevOps Project — Azure Terraform, step by step

[![Terraform CI](https://github.com/nish-788/Devops-Project/actions/workflows/terraform.yml/badge.svg)](https://github.com/nish-788/Devops-Project/actions/workflows/terraform.yml)

A hands-on DevOps project that builds a small, scalable Azure setup with
Terraform, one piece at a time. The goal is to learn real infrastructure
by building it, not just reading about it.

**Current stage:** a Linux VM behind a secured network, with Nginx serving
a test page, plus a Storage Account for app assets.

## What it creates

- Azure Resource Group
- Virtual Network `10.0.0.0/16` + Subnet `10.0.1.0/24`
- Network Security Group — SSH only from your IP, HTTP open to everyone
- Standard Static Public IP
- Linux VM (Ubuntu 22.04, `Standard_B1s` by default) with Nginx installed on boot
- Storage Account (in `modules/storage`) for static assets

```
Internet
   |
   | HTTP (80) / SSH (22, your IP only)
   v
Public IP -> NIC -> NSG -> Subnet -> VM (Nginx)
                                  -> Storage Account
```

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5.0
- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli)
- An Azure subscription (free account works — this uses free / cheap tiers)

## Quick start

1. Log in to Azure:

   ```bash
   az login
   az account set --subscription "<your-subscription-name-or-id>"
   ```

2. Find your public IP, and create your variables file (never commit it):

   ```bash
   curl -s https://ifconfig.me
   cp terraform.tfvars.example terraform.tfvars
   # edit terraform.tfvars and put your IP in my_ip, e.g. "203.0.113.10"
   ```

3. Deploy:

   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

4. Open the website URL from the output:

   ```bash
   terraform output website_url
   ```

5. SSH in:

   ```bash
   terraform output -raw ssh_command
   # then run the command it prints, e.g. ssh -i id_rsa.pem azureuser@<public-ip>
   ```

6. Destroy when you're done, so you don't pay for a running VM:

   ```bash
   terraform destroy
   ```

## Variables

| Name | Default | What it does |
| --- | --- | --- |
| `prefix` | `handson` | Prefix for all resource names |
| `location` | `centralus` | Azure region |
| `admin_username` | `azureuser` | VM admin user |
| `vm_size` | `Standard_B1s` | Cheap VM size, change if you need more power |
| `my_ip` | *(required)* | Your public IP, without `/32`. SSH is only allowed from this IP |

## Project structure

```
.
├── main.tf                 # Resource group, network, NSG, VM
├── variables.tf            # All inputs, with validation
├── outputs.tf              # Resource group, IP, website URL, SSH command
├── providers.tf            # Terraform + Azure provider versions
├── modules/
│   └── storage/            # Storage Account module
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── .github/workflows/
│   └── terraform.yml       # CI: fmt + validate on every PR
├── terraform.tfvars.example
├── LICENSE                 # MIT
└── CONTRIBUTING.md
```

## Continuous integration

Every pull request and every push to `main` runs GitHub Actions
([`.github/workflows/terraform.yml`](.github/workflows/terraform.yml)):

- `terraform fmt -check -recursive` — formatting must be clean
- `terraform init -backend=false` + `terraform validate` — the
  configuration must be valid

This job needs no Azure login, so it stays green for contributors.
A `terraform plan` job is included in the workflow file, commented
out — to enable it, add the Azure service-principal secrets listed
there (`AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`).

## Cost note

The VM defaults to `Standard_B1s` and the Storage Account uses the
standard low-cost tier. A Standard Public IP still costs a small amount
while it exists. Run `terraform destroy` when you're done practising.

## Roadmap

- [x] Step 1: Resource group + VNet + VM + Nginx
- [x] Step 2: Storage Account as a reusable module
- [ ] Step 3: Remote state backend (Azure Storage) so state isn't local
- [x] Step 4: GitHub Actions — `terraform fmt` and `validate` on every PR (`plan` is in the workflow, commented out until Azure secrets are added)
- [ ] Step 5: Monitoring + alerts for the VM

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Small, focused PRs are welcome —
a bug fix, a doc fix, or one new module at a time.

## License

MIT — see [LICENSE](LICENSE).
