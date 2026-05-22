output "integration_folder_id" {
  value = grafana_folder.integration.id
}

output "integration_folder_title" {
  value = grafana_folder.integration.title
}

output "dashboard_uids" {
  value = {
    for k, v in grafana_dashboard.integration_dashboards :
    k => v.uid
  }
}

output "dashboard_urls" {
  value = {
    for k, v in grafana_dashboard.integration_dashboards :
    k => "${var.grafana_url}${v.url}"
  }
}