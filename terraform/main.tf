terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  # Backend blocks can't use variables, so the bucket name is hardcoded
  backend "gcs" {
    bucket = "olist-analytics-517519-tfstate"
    prefix = "terraform/state"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "gcs" {
  source     = "./modules/gcs"
  project_id = var.project_id
  location   = var.region
}

module "bigquery" {
  source   = "./modules/bigquery"
  location = var.region
  datasets = var.bq_datasets
}

module "iam" {
  source          = "./modules/iam"
  project_id      = var.project_id
  raw_bucket_name = module.gcs.raw_bucket_name
}
module "wif" {
  source      = "./modules/wif"
  project_id  = var.project_id
  github_repo = var.github_repo
}