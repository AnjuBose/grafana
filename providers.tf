// ...existing code...
terraform {
  required_providers {
    grafana = {
      source  = "grafana/grafana"
      version = ">= 4.31.1"   # grafana_cloud_integration requires 3.7+
    }
  }
}
provider "grafana" {
    url =  var.grafana_url
    auth = var.grafana_token
    # configure url/token via variables or environment
}
