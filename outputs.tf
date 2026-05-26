###############################################################################
# grafana-cloud-integration/outputs.tf
#
# Exposes all read-only attributes returned by grafana_cloud_integration:
#   dashboard_folder   – The dashboard folder associated with this integration
#   installation_id    – The Terraform resource ID for this integration
#   installed_version  – The version of the installed integration
#   latest_version     – The latest version available for this integration
#   name               – The display name of the integration
###############################################################################

output "integrations" {
  description = "Map of slug → all attributes for each provisioned integration."
  value = {
    for slug, r in grafana_cloud_integration.this : slug => {
      slug               = r.slug
      alerts_enabled     = r.alerts_enabled
      name               = r.name
      installation_id    = r.installation_id
      installed_version  = r.installed_version
      latest_version     = r.latest_version
      dashboard_folder   = r.dashboard_folder
    }
  }
}

# --- Flat convenience outputs ---

output "dashboard_folders" {
  description = "Map of slug → dashboard_folder path for each integration."
  value       = { for slug, r in grafana_cloud_integration.this : slug => r.dashboard_folder }
}

output "installation_ids" {
  description = "Map of slug → installation_id for each integration."
  value       = { for slug, r in grafana_cloud_integration.this : slug => r.installation_id }
}

output "installed_versions" {
  description = "Map of slug → installed_version for each integration."
  value       = { for slug, r in grafana_cloud_integration.this : slug => r.installed_version }
}

output "latest_versions" {
  description = "Map of slug → latest_version available for each integration."
  value       = { for slug, r in grafana_cloud_integration.this : slug => r.latest_version }
}

output "names" {
  description = "Map of slug → display name for each integration."
  value       = { for slug, r in grafana_cloud_integration.this : slug => r.name }
}

output "slugs" {
  description = "List of all integration slugs managed by this module."
  value       = [for slug, _ in grafana_cloud_integration.this : slug]
}
