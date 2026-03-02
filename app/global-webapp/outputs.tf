# =============================================================================
# OUTPUTS
# =============================================================================
# Important information displayed after successful deployment
# =============================================================================

output "deployment_id" {
  description = "Unique identifier for this deployment"
  value       = random_string.deployment_id.result
}

output "regional_endpoints" {
    description = "Direct URLs to each regional web server (for testing failover)"
    value = {
        for region_key, webapp in module.regional_webapp : region_key => {
            region = local.regions[region_key].display_name
            public_url = "http://${webapp.fqdn}"
            public_ip  = webapp.public_ip_address
            vm_name    = webapp.vm_name
            ssh_command = "ssh ${webapp.admin_username}@${webapp.public_ip_address}"
        }
    }
}