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
    url = "https://anjuboseac.grafana.net/"
    auth = "glsa_156mZOtLekFaCUceg7gAEsNWaFjKAV1C_b9a2c9eb"
    # configure url/token via variables or environment
}
