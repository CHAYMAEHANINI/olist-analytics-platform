from airflow.operators.trigger_dagrun import TriggerDagRunOperator
"""Daily ingestion of Olist CSVs: local -> GCS -> BigQuery raw."""
import os
from datetime import datetime, timedelta
from pathlib import Path

from airflow.decorators import dag, task
from google.cloud import bigquery, storage

from include.ingest import (TABLES, add_metadata, check_table, load_to_bq,
                            upload_to_gcs)

PROJECT = os.environ["GCP_PROJECT_ID"]
BUCKET = os.environ["RAW_BUCKET"]
DATA_DIR = Path("/opt/airflow/data")


@dag(
    dag_id="ingest_olist",
    start_date=datetime(2026, 12, 1),
    schedule="@daily",
    catchup=False,
    default_args={"retries": 2, "retry_delay": timedelta(minutes=2)},
    tags=["olist", "ingestion"],
)
def ingest_olist():
    @task
    def ingest_table(table: str, ds=None):
        filename, pk, schema = TABLES[table]
        gcs = storage.Client(project=PROJECT)
        bq = bigquery.Client(project=PROJECT, location="europe-west1")

        uri = upload_to_gcs(gcs, BUCKET, DATA_DIR / filename, table, ds)
        table_id = load_to_bq(bq, PROJECT, table, uri, schema)
        add_metadata(bq, table_id, uri)
        check_table(bq, table_id, pk)

        ingest = ingest_table.expand(table=list(TABLES))

    trigger_dbt = TriggerDagRunOperator(
        task_id="trigger_dbt_build",
        trigger_dag_id="dbt_build_olist",
        wait_for_completion=False,
    )

    ingest >> trigger_dbt


ingest_olist()