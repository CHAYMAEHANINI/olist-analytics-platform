variable "project_id" {
  type = string
}

variable "raw_bucket_name" {
  type = string
}

# Service accounts
resource "google_service_account" "airflow" {
  account_id   = "sa-airflow"
  display_name = "Airflow ingestion"
}

resource "google_service_account" "dbt" {
  account_id   = "sa-dbt"
  display_name = "dbt transformations"
}

# Airflow: write files to the raw bucket
resource "google_storage_bucket_iam_member" "airflow_bucket" {
  bucket = var.raw_bucket_name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.airflow.email}"
}

# Airflow: load data into BigQuery
resource "google_project_iam_member" "airflow_bq" {
  for_each = toset(["roles/bigquery.dataEditor", "roles/bigquery.jobUser"])
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.airflow.email}"
}

# dbt: read and write tables, run queries
resource "google_project_iam_member" "dbt_bq" {
  for_each = toset([
    "roles/bigquery.dataEditor",
    "roles/bigquery.jobUser",
    "roles/bigquery.readSessionUser",
  ])
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.dbt.email}"
}

output "airflow_sa_email" {
  value = google_service_account.airflow.email
}

output "dbt_sa_email" {
  value = google_service_account.dbt.email
}