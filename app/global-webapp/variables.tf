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