# Azure Terraform Lab

Provisions a Linux VM fleet on Azure using Terraform.

## Infrastructure

| Resource | Details |
|---|---|
| Resource Group | `rg-dev-001` in East US |
| Virtual Network | `10.0.0.0/16` with one `10.0.1.0/24` subnet |
| VMs | 5 × Ubuntu 22.04 LTS on `Standard_B2s` |
| Networking | Static public IPs, SSH (port 22) via subnet-level NSG |
| Authentication | SSH key only — password auth disabled |

## File Structure

```
├── provider.tf          # AzureRM ~> 4.0 provider and backend config
├── variables.tf         # All configurable parameters
├── vnet.tf              # Resource group, VNet, Subnet, NSG
├── vm.tf                # Public IPs, NICs, Linux VMs (for_each)
├── outputs.tf           # Resource IDs, IPs, SSH commands
├── terraform.tfvars     # Variable overrides
└── .gitignore
```

## Prerequisites

- Terraform >= 1.5
- Azure CLI authenticated (`az login`)
- SSH key pair at `~/.ssh/id_rsa.pub` (or override `ssh_public_key_path`)

## Usage

```bash
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

To connect after provisioning:

```bash
terraform output ssh_commands
```

## Configuration

Edit `terraform.tfvars` to change VM count, size, region, networking, or tags. All values are parameterized — nothing is hardcoded in resource definitions.

## Cleanup

```bash
terraform destroy
```
