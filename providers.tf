// ...existing code...
terraform {
    required_version = ">= 1.0"
    required_providers {
        grafana = {
            source  = "grafana/grafana"
            version = "~> 1.0"
        }
    }
}

provider "grafana" {
    url =  var.grafana_url
    auth =  var.grafana_token
    # configure url/token via variables or environment
}
