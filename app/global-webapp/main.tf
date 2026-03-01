locals {
  #Subscription details
  subscription = {
    id         = var.subscription_id
    short_code = "blzt"
  }

  # Region configurations
  regions = {
    cacn = {
      display_name       = "Canada Central"
      location           = "canadacentral"
      message            = "Running in Canada Central!"
      vnet_address_space = "10.90.0.0/16"
      public_subnet_a    = "10.90.1.0/24"
      public_subnet_b    = "10.90.2.0/24"
    }
    caea = {
      display_name       = "Canada East"
      location           = "canadaeast"
      message            = "Running in Canada East!"
      vnet_address_space = "10.91.0.0/16"
      public_subnet_a    = "10.91.1.0/24"
      public_subnet_b    = "10.91.2.0/24"
    }
  }

  naming_prefix = "${var.project_prefix}${local.subscription.short_code}"

  common_tags = merge(
    var.tags,
    {
      DeploymentID = random_string.deployment_id.result
      Created      = time_static.created.rfc3339
      project      = "Cloud Skills Challenge - Global Load Balancing"
    }
  )
}