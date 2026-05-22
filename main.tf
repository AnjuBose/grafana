resource "grafana_folder" "devops" {
  title = "DevOps Dashboards"
}

resource "grafana_folder" "alerts" {
  title = "Alerts"
}
resource "grafana_rule_group" "alerts" {
  name             = "CPU Alerts"
  folder_uid       = grafana_folder.alerts.uid
  interval_seconds = 60
  org_id           = 1

  rule {
    name      = "High CPU Usage"
    condition = "A"

    data {
      ref_id = "A"

      relative_time_range {
        from = 600
        to   = 0
      }

      datasource_uid = "__expr__"

      model = jsonencode({
        expression = "1 == 1"
        type       = "math"
        refId      = "A"
      })
    }

    no_data_state  = "NoData"
    exec_err_state = "Error"
    for            = "1m"

    annotations = {
      summary = "CPU usage alert"
    }

    labels = {
      severity = "warning"
    }

    is_paused = false
  }
}
resource "grafana_contact_point" "email" {
  name = "email-alerts"

  email {
    addresses = ["anjuboseac@gmail.com"]
  }
}
resource "grafana_folder" "integration" {
  title = local.integration_folder
}

resource "grafana_dashboard" "integration_dashboards" {
  for_each = toset(var.dashboard_files)

  folder = grafana_folder.integration.id

  config_json = file(each.value)

  overwrite = true
}