# -------------------------------------------------------
# Variables — every configurable value lives here
# -------------------------------------------------------

# --- General ---

variable "environment" {
  description = "Environment label used in the naming convention (e.g. dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-dev-001"
}

# --- Networking ---

variable "vnet_address_space" {
  description = "CIDR block for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefixes" {
  description = "CIDR block for the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

# --- Virtual Machines ---

variable "vm_count" {
  description = "Number of identical Linux VMs to provision"
  type        = number
  default     = 5

  validation {
    condition     = var.vm_count >= 1 && var.vm_count <= 50
    error_message = "vm_count must be between 1 and 50."
  }
}

variable "vm_size" {
  description = "Azure VM SKU"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "SSH admin username for every VM"
  type        = string
  default     = "azureadmin"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key file on the machine running Terraform"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "os_disk_type" {
  description = "Managed disk storage account type"
  type        = string
  default     = "Standard_LRS"
}

# --- Ubuntu 22.04 image coordinates ---

variable "image_publisher" {
  type    = string
  default = "Canonical"
}

variable "image_offer" {
  type    = string
  default = "0001-com-ubuntu-server-jammy"
}

variable "image_sku" {
  type    = string
  default = "22_04-lts-gen2"
}

# --- Tags ---

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default = {
    ManagedBy = "terraform"
  }
}
