# Azure VM Terraform Project

This project uses Terraform and local modules to provision an Azure Linux VM with its network infrastructure. Resources include a resource group, storage account and private container, virtual network, subnet, network security group (NSG), static public IP, network interface (NIC), and Ubuntu VM.

## Workflow

## Azure VM Architecture
<img width="1006" height="667" alt="flat vm landing zone" src="https://github.com/user-attachments/assets/bf990b4f-ffd8-476b-b861-976f21e93c33" />


1. `terraform.tfvars` supplies configuration values to the root variables.
2. The root `main.tf` calls each local module and passes its input values.
3. Terraform creates the resource group, storage, network, subnet, public IP, and NSG. The NIC looks up the subnet and attaches the public IP.
4. The VM module attaches the NIC to the VM and associates the NSG with the NIC.

The public IP provides an internet-facing address for the NIC. The NIC also receives a dynamic private IP from the subnet. The NSG currently allows inbound TCP traffic on ports 22 (SSH) and 80 (HTTP) from any source; restrict this before using the configuration in production.

Modules export resource IDs using `output` blocks so the root configuration can pass those IDs to other modules. The NIC module uses a `data` block to look up the subnet rather than create it. Its subnet name, virtual network name, and resource group are hard-coded in `azurerm_network_interface/data.tf`, so keep them aligned with the subnet configuration.

## Run

Authenticate to Azure, then initialize, review, and apply:

```powershell
terraform init
terraform validate
terraform plan
terraform apply
```

Use `terraform destroy` to remove resources managed by this configuration. The storage container created here is not configured as Terraform's state backend.

**Security:** Do not commit administrator passwords or other secrets in `terraform.tfvars`. Protect Terraform state, which may contain sensitive values.
