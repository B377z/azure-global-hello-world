# =============================================================================
# MODULE INPUT VARIABLES
# =============================================================================
# These variables make the module reusable across different regions and
# configurations. The parent module will pass in region-specific values.
# =============================================================================
variable "naming_prefix" {
  description = "Prefix for all resource names (e.g., 'lab11-cacn')"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be created (e.g., 'canadacentral')"
  type        = string
}

variable "region_display_name" {
  description = "Human-readable region name for display (e.g., 'Canada Central')"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to create resources in"
  type        = string
}

variable "vnet_address_space" {
  description = "CIDR block for the virtual network (e.g., '10.90.0.0/18')"
  type        = string
}

variable "public_subnet_a_prefix" {
  description = "CIDR block for the public webapp subnet (e.g., '10.90.1.0/24')"
  type        = string
}

/*variable "public_subnet_b_prefix" {
  description = "CIDR block for the public webapp subnet (e.g., '10.90.2.0/24')"
  type        = string
}

variable "private_subnet_a_prefix" {
  description = "CIDR block for private subnet A (e.g., '10.90.3.0/24')"
  type        = string
}

variable "private_subnet_b_prefix" {
  description = "CIDR block for private subnet B (e.g., '10.90.4.0/24')"
  type        = string
}*/

variable "vm_size" {
  description = "Azure VM size/SKU (e.g., 'Standard_B2s')"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Admin username for SSH access to the VM"
  type        = string
  default     = "azureadmin"
}

variable "ssh_public_key" {
  description = "SSH public key content for VM authentication"
  type        = string
}

variable "hello_message" {
  description = "Custom message to display on the webpage"
  type        = string
}

variable "dns_label" {
  description = "DNS label for the public IP (must be globally unique)"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}