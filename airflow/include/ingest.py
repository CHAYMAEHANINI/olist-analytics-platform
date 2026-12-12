"""Ingest Olist CSV files: local -> GCS -> BigQuery raw (idempotent)."""
import argparse
import logging
from datetime import date, datetime, timezone
from pathlib import Path

from google.cloud import bigquery, storage

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
log = logging.getLogger("ingest")

S = bigquery.SchemaField

# table name -> (csv file, primary key column, schema)
TABLES = {
    "customers": (
        "olist_customers_dataset.csv",
        "customer_id",
        [S("customer_id", "STRING"), S("customer_unique_id", "STRING"),
         S("customer_zip_code_prefix", "STRING"), S("customer_city", "STRING"),
         S("customer_state", "STRING")],
    ),
    "orders": (
        "olist_orders_dataset.csv",
        "order_id",
        [S("order_id", "STRING"), S("customer_id", "STRING"), S("order_status", "STRING"),
         S("order_purchase_timestamp", "TIMESTAMP"), S("order_approved_at", "TIMESTAMP"),
         S("order_delivered_carrier_date", "TIMESTAMP"),
         S("order_delivered_customer_date", "TIMESTAMP"),
         S("order_estimated_delivery_date", "TIMESTAMP")],
    ),
    "order_items": (
        "olist_order_items_dataset.csv",
        "order_id",
        [S("order_id", "STRING"), S("order_item_id", "INTEGER"), S("product_id", "STRING"),
         S("seller_id", "STRING"), S("shipping_limit_date", "TIMESTAMP"),
         S("price", "FLOAT"), S("freight_value", "FLOAT")],
    ),
    "order_payments": (
        "olist_order_payments_dataset.csv",
        "order_id",
        [S("order_id", "STRING"), S("payment_sequential", "INTEGER"),
         S("payment_type", "STRING"), S("payment_installments", "INTEGER"),
         S("payment_value", "FLOAT")],
    ),
    "order_reviews": (
        "olist_order_reviews_dataset.csv",
        "review_id",
        [S("review_id", "STRING"), S("order_id", "STRING"), S("review_score", "INTEGER"),
         S("review_comment_title", "STRING"), S("review_comment_message", "STRING"),
         S("review_creation_date", "TIMESTAMP"),
         S("review_answer_timestamp", "TIMESTAMP")],
    ),
    "products": (
        "olist_products_dataset.csv",
        "product_id",
        [S("product_id", "STRING"), S("product_category_name", "STRING"),
         S("product_name_lenght", "INTEGER"), S("product_description_lenght", "INTEGER"),
         S("product_photos_qty", "INTEGER"), S("product_weight_g", "INTEGER"),
         S("product_length_cm", "INTEGER"), S("product_height_cm", "INTEGER"),
         S("product_width_cm", "INTEGER")],
    ),
    "sellers": (
        "olist_sellers_dataset.csv",
        "seller_id",
        [S("seller_id", "STRING"), S("seller_zip_code_prefix", "STRING"),
         S("seller_city", "STRING"), S("seller_state", "STRING")],
    ),
    "geolocation": (
        "olist_geolocation_dataset.csv",
        "geolocation_zip_code_prefix",
        [S("geolocation_zip_code_prefix", "STRING"), S("geolocation_lat", "FLOAT"),
         S("geolocation_lng", "FLOAT"), S("geolocation_city", "STRING"),
         S("geolocation_state", "STRING")],
    ),
    "product_category_translation": (
        "product_category_name_translation.csv",
        "product_category_name",
        [S("product_category_name", "STRING"),
         S("product_category_name_english", "STRING")],
    ),
}


def upload_to_gcs(client, bucket_name, local_path, table, run_date):
    blob_path = f"raw/{table}/dt={run_date}/{local_path.name}"
    client.bucket(bucket_name).blob(blob_path).upload_from_filename(str(local_path))
    uri = f"gs://{bucket_name}/{blob_path}"
    log.info("Uploaded %s -> %s", local_path.name, uri)
    return uri


def load_to_bq(bq, project, table, uri, schema):
    table_id = f"{project}.raw.{table}"
    job_config = bigquery.LoadJobConfig(
        source_format=bigquery.SourceFormat.CSV,
        skip_leading_rows=1,
        schema=schema,
        write_disposition=bigquery.WriteDisposition.WRITE_TRUNCATE,  # idempotent
        allow_quoted_newlines=True,  # review comments contain line breaks
    )
    bq.load_table_from_uri(uri, table_id, job_config=job_config).result()
    return table_id


def add_metadata(bq, table_id, uri):
    """Add lineage columns after the load."""
    bq.query(f"ALTER TABLE `{table_id}` ADD COLUMN IF NOT EXISTS _ingested_at TIMESTAMP, "
             f"ADD COLUMN IF NOT EXISTS _source_file STRING").result()
    now = datetime.now(timezone.utc).isoformat()
    bq.query(f"UPDATE `{table_id}` SET _ingested_at = TIMESTAMP('{now}'), "
             f"_source_file = '{uri}' WHERE TRUE").result()


def check_table(bq, table_id, pk):
    rows = list(bq.query(
        f"SELECT COUNT(*) AS n, COUNTIF({pk} IS NULL) AS null_pk FROM `{table_id}`"
    ).result())[0]
    if rows.n == 0:
        raise ValueError(f"{table_id}: table is empty")
    if rows.null_pk > 0:
        raise ValueError(f"{table_id}: {rows.null_pk} null values in {pk}")
    log.info("Check OK %s: %s rows, no null %s", table_id, rows.n, pk)


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--project", required=True)
    p.add_argument("--bucket", required=True)
    p.add_argument("--data-dir", default="data")
    p.add_argument("--run-date", default=date.today().isoformat())
    args = p.parse_args()

    gcs = storage.Client(project=args.project)
    bq = bigquery.Client(project=args.project, location="europe-west1")

    for table, (filename, pk, schema) in TABLES.items():
        local = Path(args.data_dir) / filename
        uri = upload_to_gcs(gcs, args.bucket, local, table, args.run_date)
        table_id = load_to_bq(bq, args.project, table, uri, schema)
        add_metadata(bq, table_id, uri)
        check_table(bq, table_id, pk)

    log.info("Ingestion finished for run date %s", args.run_date)


if __name__ == "__main__":
    main()