variable "project_id" {
  type = string
}

variable "location" {
  type = string
}

resource "google_storage_bucket" "raw" {
  name                        = "${var.project_id}-raw"
  location                    = var.location
  uniform_bucket_level_access = true
  force_destroy               = true # lets `terraform destroy` delete a non-empty bucket

  lifecycle_rule {
    condition {
      age = 90
    }
    action {
      type = "Delete"
    }
  }
}

output "raw_bucket_name" {
  value = google_storage_bucket.raw.name
}