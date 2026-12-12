variable "location" {
  type = string
}

variable "datasets" {
  type = list(string)
}

resource "google_bigquery_dataset" "this" {
  for_each                   = toset(var.datasets)
  dataset_id                 = each.value
  location                   = var.location
  delete_contents_on_destroy = true # lets `terraform destroy` clean up
}

output "dataset_ids" {
  value = [for d in google_bigquery_dataset.this : d.dataset_id]
}