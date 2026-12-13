output "raw_bucket_name" {
  value = module.gcs.raw_bucket_name
}

output "bigquery_datasets" {
  value = module.bigquery.dataset_ids
}

output "airflow_service_account" {
  value = module.iam.airflow_sa_email
}

output "dbt_service_account" {
  value = module.iam.dbt_sa_email
}
output "ci_service_account" {
  value = module.wif.ci_sa_email
}

output "wif_provider" {
  value = module.wif.wif_provider
}