variable "grafana_url" {}

variable "grafana_token" {
  sensitive = true
}


variable "grafana_auth" {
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