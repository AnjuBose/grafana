resource "grafana_folder" "devops" {
  title = "DevOps Dashboards"
}
resource "grafana_rule_group" "alerts" {
  name             = "CPU Alerts"
  folder_uid       = grafana_folder.devops.uid
  interval_seconds = 60
}