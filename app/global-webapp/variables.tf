variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  default     = "8493dc0b-b480-40dd-bef5-c47dce3a9348"
}

variable "project_prefix" {
  description = "Prefix for all resource names"
  type        = string
  default     = "tf-labs-"
}

variable "tags" {
  description = "Default tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "Lab"
    ManagedBy   = "Terraform"
    Lab         = "1.1 - Global Load Balancing"
  }
}

variable "admin_username" {
  description = "Admin username for SSH access to VMs"
  type        = string
  default     = "azureadmin"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key file for VM authentication"
  type        = string
  default     = "~/.ssh/id_rsa.pub"

  # On Windows, this might be: "C:/Users/YourUsername/.ssh/id_rsa.pub"
  # If you don't have an SSH key, generate one with: ssh-keygen -t rsa -b 4096
}

variable "vm_size" {
  description = "Azure VM size/SKU for web servers"
  type        = string
  default     = "Standard_B2s"

  # You can change to other sizes:
  # - Standard_B1s (1 vCPU, 1GB RAM) - Smallest/cheapest
  # - Standard_B2s (2 vCPU, 4GB RAM) - Good balance
  # - Standard_D2s_v3 (2 vCPU, 8GB RAM) - Better performance
}