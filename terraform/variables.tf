variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "Location for GCS and BigQuery (must match)"
  type        = string
  default     = "europe-west1"
}

variable "bq_datasets" {
  description = "BigQuery datasets to create"
  type        = list(string)
  default     = ["raw", "staging", "marts", "dev"]
}
variable "github_repo" {
  description = "GitHub repository (owner/name) allowed to deploy"
  type        = string
  default     = "CHAYMAEHANINI/olist-analytics-platform"
}