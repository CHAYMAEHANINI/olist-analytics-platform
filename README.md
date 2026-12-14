<div align="center">


# Olist Analytics Platform

![CI](https://github.com/CHAYMAEHANINI/olist-analytics-platform/actions/workflows/ci.yml/badge.svg)
![CD](https://github.com/CHAYMAEHANINI/olist-analytics-platform/actions/workflows/cd.yml/badge.svg)

A batch ELT platform on Google Cloud that turns raw e-commerce CSV files into tested, documented, analytics-ready tables. It is orchestrated with Airflow, modeled with dbt on BigQuery, provisioned with Terraform and delivered through GitHub Actions without any stored credentials.

**Stack:**
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Apache Airflow](https://img.shields.io/badge/Apache_Airflow-017CEE?style=flat-square&logo=apacheairflow&logoColor=white)
![Cloud Storage](https://img.shields.io/badge/Cloud_Storage-4285F4?style=flat-square&logo=googlecloudstorage&logoColor=white)
![BigQuery](https://img.shields.io/badge/BigQuery-669DF6?style=flat-square&logo=googlebigquery&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-FF694A?style=flat-square&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI%2BPHBhdGggZmlsbD0iI0ZGRkZGRiIgZD0iTTE3LjkwMDQgOS4zNzYzYTguMTQ4OCA4LjE0ODggMCAwIDAtMy4wNDIxLTMuMTIwNmwxLjc3MDguODM4NWExMC4yODc0IDEwLjI4NzQgMCAwIDEgMy43NCAzLjAwMDdsMy4yMzQtNS45Mjk1YTIuODU0NiAyLjg1NDYgMCAwIDAtLjA2MTEtMi45NjA0QzIyLjc1NjYuMDM3MSAyMS4yMTEyLS4zNDA5IDE5Ljk3NTQuMzMyN2wtNS44NzQ5IDMuMjEwMWE0LjM2MTIgNC4zNjEyIDAgMCAxLTQuMTc2MSAwTDQuMTc2OS40MDhhMi44NTQ1IDIuODU0NSAwIDAgMC0yLjk1OTIuMDYzMmMtMS4xNjczLjc4NTMtMS41NDUyIDIuMzMtLjg3MjMgMy41NjU1TDMuNTUgOS45MTA2YTQuMzYxMiA0LjM2MTIgMCAwIDEgMCA0LjE3NzJsLTMuMTI3MiA1Ljc0M2EyLjg2IDIuODYgMCAwIDAgLjA4NSAyLjk5NzRjLjc5NCAxLjE0MzggMi4zMjI1IDEuNTA1NCAzLjU0NDguODM4NWw2LjA1ODEtMy4zMDQ5YTEwLjI4NzcgMTAuMjg3NyAwIDAgMS0zLjAwNTEtMy43NDU0bC0uODM3NC0xLjc3MDhhOC4xNDggOC4xNDggMCAwIDAgMy4xMjA2IDMuMDQyMWwxMC41ODMyIDUuNzc5YzEuMjIxMy42NjYgMi43NDgxLjMwNTUgMy41NDI2LS44MzYzYTIuODY5OSAyLjg2OTkgMCAwIDAgLjA3OTYtMy4wMDE4TDE3LjkwMDQgOS4zNzYzem0zLjM4MDEtNy43MzUxYy42MDIyIDAgMS4wOTA0LjQ4ODIgMS4wOTA0IDEuMDkwNHMtLjQ4ODIgMS4wOTA0LTEuMDkwNCAxLjA5MDQtMS4wOTA0LS40ODgyLTEuMDkwNC0xLjA5MDQuNDg4Mi0xLjA5MDQgMS4wOTA0LTEuMDkwNHpNMi43NDQyIDMuODIyYy0uNjAyMiAwLTEuMDkwNC0uNDg4Mi0xLjA5MDQtMS4wOTA0cy40ODgyLTEuMDkwNCAxLjA5MDQtMS4wOTA0IDEuMDkwNC40ODgyIDEuMDkwNCAxLjA5MDRTMy4zNDY0IDMuODIyIDIuNzQ0MiAzLjgyMnptMCAxOC41MzYzYy0uNjAyMiAwLTEuMDkwNC0uNDg4Mi0xLjA5MDQtMS4wOTA0IDAtLjYwMjIuNDg4Mi0xLjA5MDQgMS4wOTA0LTEuMDkwNHMxLjA5MDQuNDg4MiAxLjA5MDQgMS4wOTA0YzAgLjYwMjItLjQ4ODIgMS4wOTA0LTEuMDkwNCAxLjA5MDR6bTEwLjM1ODUtMTEuNDQ4OWMtMS4yMDA4LS4wMDM1LTIuMTc3Ljk2NzItMi4xODA1IDIuMTY3OWEyLjE3MzggMi4xNzM4IDAgMCAwIC43MDUyIDEuNjA5MWMtMS40ODcyLS4yMDkxLTIuNTIzNC0xLjU4NDMtMi4zMTQyLTMuMDcxNi4yMDkxLTEuNDg3MiAxLjU4NDMtMi41MjM0IDMuMDcxNi0yLjMxNDJhMi43MTk0IDIuNzE5NCAwIDAgMSAyLjMxNDIgMi4zMTQyIDIuMTYyMyAyLjE2MjMgMCAwIDAtMS41OTYzLS43MDU0em04LjE3NzggMTEuNDQ4OWMtLjYwMjIgMC0xLjA5MDQtLjQ4ODItMS4wOTA0LTEuMDkwNCAwLS42MDIyLjQ4ODItMS4wOTA0IDEuMDkwNC0xLjA5MDRzMS4wOTA0LjQ4ODIgMS4wOTA0IDEuMDkwNGMwIC42MDIyLS40ODgyIDEuMDkwNC0xLjA5MDQgMS4wOTA0eiIvPjwvc3ZnPg%3D%3D)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=flat-square&logo=terraform&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI%2BPHBhdGggZmlsbD0iIzFGMjkzNyIgZD0iTTEwIDEyYTEgMSAwIDAgMSAxIDF2MTFINGExIDEgMCAwIDEtMS0xVjEzYTEgMSAwIDAgMSAxLTFoNlptLTItLjVWN2ExIDEgMCAwIDEgMS0xaDZhMSAxIDAgMCAxIDEgMXYxN2gtNC41VjEzYTEuNSAxLjUgMCAwIDAtMS41LTEuNUg4Wm01LTZWMWExIDEgMCAwIDEgMS0xaDZhMSAxIDAgMCAxIDEgMXYyMmExIDEgMCAwIDEtMSAxaC0zLjVWN0ExLjUgMS41IDAgMCAwIDE1IDUuNWgtMloiLz48L3N2Zz4%3D)

</div>
---

## Table of contents

1. [Problem](#problem)
2. [Solution](#solution)
3. [Architecture](#architecture)
4. [Key numbers](#key-numbers)
5. [Data model](#data-model)
6. [Data quality findings](#data-quality-findings)
7. [Orchestration](#orchestration)
8. [CI/CD and security](#cicd-and-security)
9. [Design decisions](#design-decisions)
10. [Repository structure](#repository-structure)
11. [How to run it](#how-to-run-it)
12. [Limitations and next steps](#limitations-and-next-steps)

---

## Problem

Olist sells through several sources (orders, payments, reviews, sellers). Data arrives as raw CSV files with quality issues, there are no tests, and each analyst computes revenue differently. The goal is to build one reliable, tested and automated pipeline that gives everyone the same numbers.

The final tables must answer these business questions:

| # | Question | Answered by |
|---|----------|-------------|
| 1 | What are the daily and monthly revenue, and which categories drive it? | `mart_daily_revenue`, `mart_category_revenue` |
| 2 | How long do deliveries take, and which states and sellers are the worst? | `mart_delivery_by_state`, `mart_seller_performance` |
| 3 | Which customers come back (retention)? | `mart_customer_retention` |
| 4 | How do review scores relate to late deliveries? | `fct_orders` (`is_late`, `avg_review_score`) |

## Solution

- **Ingest** the 9 source files into Cloud Storage and BigQuery with explicit schemas and idempotent loads.
- **Transform** them with dbt into staging, intermediate and mart layers (a star schema plus reporting tables), with tests on every layer.
- **Orchestrate** the whole flow with Airflow: dbt only runs after all 9 tables have loaded successfully.
- **Provision** all infrastructure as code with Terraform.
- **Ship** changes through pull requests: lint, then a full `dbt build` into an isolated dataset, then a production build on merge.

One metric definition is enforced everywhere: **revenue is the sum of item price on delivered orders, by purchase date. Freight is excluded.**

## Architecture

![Architecture](docs/architecture.png)

## Key numbers

| Item | Value |
|------|-------|
| Source tables loaded | 9 (about 1.55M rows, of which 1,000,163 are geolocation rows) |
| dbt models | 20 (7 staging, 2 intermediate, 11 marts) |
| dbt tests | 50, plus source freshness checks |
| Total delivered revenue | 13.22M BRL on 96,478 delivered orders |
| Orders in the fact table | 99,441 (verified unique after repeated incremental runs) |
| Infrastructure | Managed by Terraform (buckets, datasets, service accounts, IAM, Workload Identity) |
| Region | `europe-west1` |

## Data model

![dbt lineage](docs/dbt_lineage.png)

| Layer | Models | Materialization |
|-------|--------|-----------------|
| Sources | 8 `raw` tables with freshness checks | BigQuery tables |
| Staging | `stg_orders`, `stg_order_items`, `stg_payments`, `stg_reviews`, `stg_customers`, `stg_sellers`, `stg_products` | Views |
| Intermediate | `int_orders_enriched`, `int_customer_orders` | Views |
| Marts, dimensions | `dim_customers`, `dim_sellers`, `dim_products`, `dim_date` | Tables |
| Marts, facts | `fct_orders` (incremental), `fct_order_items` | Tables |
| Marts, reporting | `mart_daily_revenue`, `mart_category_revenue`, `mart_seller_performance`, `mart_delivery_by_state`, `mart_customer_retention` | Tables |

Notable modeling choices:

- **`customer_unique_id`, not `customer_id`.** Olist creates a new `customer_id` for every order, so retention built on it would show zero repeat buyers.
- **Review deduplication** in staging: Olist reviews contain duplicate rows, so the latest answer per `(review_id, order_id)` is kept.
- **Typo fixes in staging:** the source columns `product_name_lenght` and `product_description_lenght` are renamed here.
- **`fct_orders` is incremental** (MERGE on `order_id`, 3-day lookback, partitioned by `purchase_date`, clustered by `order_status`).

## Data quality findings

Two custom dbt tests run at `warn` severity. They are documented findings, not hidden or filtered out, so the business can decide how to treat them.

1. **8 delivered orders have no delivery date.** They count in revenue, but are excluded from delivery-time averages.
2. **247 delivered orders (0.26%) have payments that differ from items plus freight by more than 1 BRL.** 239 of them involve credit card payments (average 6.4 installments), and in the large majority of cases the customer paid more than the order value. This is consistent with installment interest, but the data cannot prove it.

## Orchestration

Two Airflow DAGs, run locally with Docker Compose (LocalExecutor + Postgres):

| DAG | Schedule | What it does |
|-----|----------|--------------|
| `ingest_olist` | `@daily` | One mapped task per table (9, in parallel): upload to GCS, load into BigQuery `raw`, add lineage columns, run checks. Then triggers `dbt_build_olist`. |
| `dbt_build_olist` | Triggered | `prepare_project`, `dbt_deps`, `dbt_source_freshness`, `dbt_build` |

Reliability features:

- **Idempotent loads.** `WRITE_TRUNCATE` means a re-run produces the same result and never duplicates rows (verified: 99,441 distinct orders after repeated runs).
- **Explicit schemas** instead of autodetect, so a changed source column fails loudly.
- **Built-in checks** after every load: table not empty, no null primary key.
- **Lineage columns** `_ingested_at` and `_source_file` on every raw table.
- **Retries** on every task, and dbt starts only after all 9 loads succeed (`TriggerDagRunOperator`).
- dbt runs in its **own virtual environment** inside the Airflow image to avoid dependency conflicts.

![Airflow dbt DAG](docs/airflow_dbt_dag.png)

## CI/CD and security

| Workflow | Trigger | Steps |
|----------|---------|-------|
| **CI** | Pull request to `main` | `terraform fmt` and `validate`, `ruff`, `sqlfluff` (reporting only), then `dbt build` into a dedicated dataset `dbt_ci_pr_<N>`, which is dropped at the end |
| **CD** | Push to `main` touching `dbt/**` | `dbt build --target prod`, which writes to the `staging`, `intermediate` and `marts` datasets |

Security choices:

- **No stored credentials.** GitHub authenticates to Google Cloud through **Workload Identity Federation** (short-lived OIDC tokens), restricted to this repository by an attribute condition. There are no service account keys in GitHub or in the repo.
- **Least privilege.** Separate service accounts for Airflow, dbt and CI, each with only the BigQuery and Storage roles it needs. dbt v2 also requires `bigquery.readSessionUser`.
- **Terraform is applied manually, on purpose.** The CI service account has no IAM-admin rights, so the pipeline cannot change infrastructure. Changes are reviewed with `terraform plan` before `apply`.
- **Secrets stay out of Git.** `.env`, `terraform.tfvars`, credential files and `*.json` are git-ignored, and example files are committed instead.

## Design decisions

| Decision | Reason |
|----------|--------|
| Revenue = item price on delivered orders | Cancelled orders produced no revenue, and freight is not the seller's product revenue. Payments and freight stay available as separate columns. |
| Incremental MERGE with a 3-day lookback | Orders change status after purchase, so a plain "newer than the latest date" filter would miss updates. |
| Partition by `purchase_date`, cluster by `order_status` | Cuts the data scanned by date-filtered queries, and most queries filter on delivered orders. |
| `generate_schema_name` macro | Development runs stay in one dataset (`dev`), while the `prod` target writes to the real `staging` and `marts` datasets. |
| Warn-level custom tests | Known, documented data issues should be visible without blocking the pipeline. |
| Project copied to the container's local disk before dbt runs | dbt could not write files on the Windows Docker bind mount. In production the project would be baked into the image or pulled from Git. |
| Separate `dev`, `ci` and `prod` dbt targets | A pull request can never touch production tables. |

## Repository structure

```
olist-analytics-platform/
├── airflow/
│   ├── dags/                 # ingest_olist_dag.py, dbt_run_dag.py
│   ├── include/ingest.py     # ingestion logic (GCS upload, BigQuery load, checks)
│   ├── Dockerfile            # Airflow image with dbt in its own virtualenv
│   └── docker-compose.yml
├── dbt/
│   ├── models/               # staging, intermediate, marts
│   ├── macros/               # generate_schema_name
│   ├── tests/                # custom generic and singular tests
│   ├── dbt_project.yml
│   └── profiles.yml          # dev, ci and prod targets (no secrets, OAuth only)
├── terraform/
│   ├── main.tf, variables.tf, outputs.tf
│   └── modules/              # gcs, bigquery, iam, wif
├── .github/workflows/        # ci.yml, cd.yml
├── docs/                     # architecture, lineage and screenshots
├── requirements.txt          # pinned dbt versions, used by CI
└── README.md
```

## How to run it

**Prerequisites:** a Google Cloud project with billing enabled (the free trial is enough), `gcloud`, Terraform, Docker, Python 3.12, and the [Olist dataset from Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

**1. Authenticate and enable APIs**

```bash
gcloud auth login
gcloud auth application-default login
gcloud config set project <your-project-id>
gcloud services enable bigquery.googleapis.com storage.googleapis.com iam.googleapis.com \
  cloudresourcesmanager.googleapis.com serviceusage.googleapis.com \
  iamcredentials.googleapis.com sts.googleapis.com
```

**2. Create the Terraform state bucket (one time) and the infrastructure**

```bash
gcloud storage buckets create gs://<your-project-id>-tfstate --location=europe-west1 --uniform-bucket-level-access
gcloud storage buckets update gs://<your-project-id>-tfstate --versioning

cd terraform
cp terraform.tfvars.example terraform.tfvars   # set project_id
# update the backend bucket name in main.tf (backend blocks cannot use variables)
terraform init
terraform plan
terraform apply
```

**3. Add the data and start Airflow**

```bash
# unzip the 9 Olist CSV files into ./data
cd airflow
cp .env.example .env                           # set GCP_PROJECT_ID and RAW_BUCKET
mkdir secrets
cp <path-to>/application_default_credentials.json secrets/   # local development only
docker compose up airflow-init
docker compose up -d
```

Open <http://localhost:8080> (local login `admin` / `admin`, never reuse it anywhere exposed), unpause and trigger `ingest_olist`. When the 9 tables load, `dbt_build_olist` starts by itself.

**4. Run dbt locally (optional)**

```bash
pip install -r requirements.txt
cd dbt
dbt deps --profiles-dir .
dbt build --profiles-dir .            # builds into the `dev` dataset
dbt docs generate --profiles-dir . && dbt docs serve --profiles-dir .
```

**5. Clean up to avoid costs**

```bash
cd terraform && terraform destroy
```

## Limitations and next steps

- **Full reload instead of daily increments.** The Olist dataset is a historical snapshot, so every run reloads the same data with `WRITE_TRUNCATE`. It is idempotent, but it does not yet simulate daily arrivals. A next step is to split orders by purchase date so each run loads one day, with backfill.
- **dbt v2 release candidate.** The project is pinned to `dbt-core 2.0.0rc15` and `dbt-bigquery 1.10.3`. Moving to the stable release is a version bump once available.
- **Local Airflow.** It runs in Docker Compose with a local credentials mount. A production setup would use a managed Airflow with an attached service account.
- **Dashboard in progress.** A Power BI report on top of the `marts` dataset is being finished and is not part of this repository yet.
- **Geolocation data** is loaded into `raw` but not modeled yet.
- **Terraform is not applied by CD.** This is deliberate (see security choices), but it means infrastructure changes remain a manual, reviewed step.

## Author

**Chaymae Hanini**

[LinkedIn](https://www.linkedin.com/in/your-profile) · [GitHub](https://github.com/CHAYMAEHANINI)