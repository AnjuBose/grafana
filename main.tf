/*resource "grafana_folder" "integration" {
  title = local.integration_folder
}

resource "grafana_dashboard" "integration_dashboards" {
  for_each = toset(var.dashboard_files)

  folder = grafana_folder.integration.id

  config_json = file(each.value)

  overwrite = true
}*/
###############################################################################
# One grafana_cloud_integration per entry in var.integrations
###############################################################################
resource "grafana_cloud_integration" "this" {
  for_each = { for i in var.integrations : i.slug => i }

  slug           = each.value.slug
  alerts_enabled = lookup(each.value, "alerts_enabled", false)
}

