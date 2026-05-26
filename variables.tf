variable "grafana_url" {}

variable "grafana_token" {
  sensitive = true
}


/*variable "grafana_auth" {
  description = "Grafana Cloud API token"
  type        = string
  sensitive   = true
}

variable "stack_slug" {
  description = "Grafana Cloud stack slug"
  type        = string
}

variable "integration_type" {
  description = "Integration type"
  type        = string

  validation {
    condition = contains(
      ["kubernetes", "azure", "loki", "prometheus"],
      var.integration_type
    )
    error_message = "Unsupported integration type."
  }
}

variable "integration_name" {
  description = "Friendly integration name"
  type        = string
}

variable "alerts_enabled" {
  description = "Enable Grafana alerts"
  type        = bool
  default     = false
}

variable "dashboard_files" {
  description = "Dashboard JSON files"
  type        = list(string)
}

###############################################################################
# grafana-cloud-integration/variables.tf
###############################################################################

###############################################################################
# Provider auth
# Set via environment variables — never hard-code tokens.
#
#   Cloud-level resources  → GRAFANA_CLOUD_ACCESS_POLICY_TOKEN
#   Stack-level resources  → GRAFANA_URL + GRAFANA_AUTH (service account token)
###############################################################################
variable "grafana_cloud_access_policy_token" {
  description = "Grafana Cloud access policy token. Set via TF_VAR_grafana_cloud_access_policy_token or GRAFANA_CLOUD_ACCESS_POLICY_TOKEN env var."
  type        = string
  sensitive   = true
}*/

###############################################################################
# Integrations list
###############################################################################
variable "integrations" {
  description = <<-EOT
    List of Grafana Cloud integrations to install.
    Each object requires `slug` and optionally `alerts_enabled`.

    Common slugs:
      linux-node   – Linux server metrics via Node Exporter
      docker       – Docker container metrics
      kubernetes   – Kubernetes cluster metrics
      windows      – Windows host metrics
      mysql        – MySQL database metrics
      postgres     – PostgreSQL database metrics
      redis        – Redis metrics
      mongodb      – MongoDB metrics
      nginx        – NGINX metrics
      apache-http  – Apache HTTP server metrics
      azure        – Azure Monitor metrics
      aws-usage    – AWS CloudWatch usage metrics
      loki         – Loki log aggregation
      prometheus   – Prometheus metrics
      otel         – OpenTelemetry collector

    Full list: https://grafana.com/docs/grafana-cloud/monitor-infrastructure/integrations/integration-reference/
  EOT
  type = list(object({
    slug           = string
    alerts_enabled = optional(bool, false)
  }))

  validation {
    condition     = length(var.integrations) > 0
    error_message = "At least one integration must be specified."
  }

  validation {
    condition     = length(var.integrations) == length(distinct([for i in var.integrations : i.slug]))
    error_message = "Each integration slug must be unique."
  }
}
