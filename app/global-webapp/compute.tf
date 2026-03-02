# =============================================================================
# ROOT MODULE - GLOBAL HELLO WORLD APPLICATION
# =============================================================================
# This is the main configuration that orchestrates the entire infrastructure.
# It creates:
# 1. Resource groups for each region
# 2. Regional web applications (using the regional-webapp module)
# 3. Traffic Manager for global load balancing (using the traffic-manager module)
# =============================================================================

# =============================================================================
# RESOURCE GROUPS
# =============================================================================
# Create one resource group per region to organize resources logically
# =============================================================================

resource "azurerm_resource_group" "region_rg" {
    for_each = local.regions
    name     = "${local.naming_prefix}-${each.key}-rg"
    location = each.value.location

    tags = merge(
        local.common_tags,
        {
            Region = each.value.display_name
        }
    )

    lifecycle {
        ignore_changes = [ tags["Created"] ]
    }
}

# =============================================================================
# REGIONAL WEB APPLICATIONS
# =============================================================================
# Deploy the regional-webapp module for each region
# This creates VNet, VM, NSG, and web server in each location
# =============================================================================
module "regional_webapp" {
    for_each = local.regions
    source   = "./modules/regional-webapp"

    # Naming and location
    naming_prefix = "${local.naming_prefix}-${each.key}"
    location      = each.value.location
    region_display_name = each.value.display_name
    resource_group_name = azurerm_resource_group.region_rg[each.key].name

    # Network Configuration
    vnet_address_space = each.value.vnet_address_space
    public_subnet_a_prefix = each.value.public_subnet_a

    # VM Configuration
    vm_size        = var.vm_size
    admin_username = var.admin_username
    ssh_public_key = file(var.ssh_public_key_path)

    # Custom message to display on the webpage
    hello_message   = each.value.hello_message
    dns_label = "${local.naming_prefix}-${each.key}-${random_string.deployment_id.result}"

    # Tags
    tags = merge(
        local.common_tags,
        {
            Region = each.value.display_name
        }
    )

    depends_on = [ azurerm_resource_group.region_rg ]
}

