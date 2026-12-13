"""Run dbt after ingestion succeeds.

The dbt project is copied to the container's local disk first, because
dbt can't write/sync files on the Windows bind mount (os error 5).
"""
from datetime import datetime, timedelta

from airflow.decorators import dag
from airflow.operators.bash import BashOperator

DBT = "/home/airflow/dbt_venv/bin/dbt"
SRC = "/opt/airflow/dbt"
WORK = "/tmp/dbt_project"
ENV = f"DBT_PROFILES_DIR={WORK}"


@dag(
    dag_id="dbt_build_olist",
    start_date=datetime(2026, 12, 1),
    schedule=None,  # triggered by the ingestion DAG
    catchup=False,
    default_args={"retries": 1, "retry_delay": timedelta(minutes=2)},
    tags=["olist", "dbt"],
)
def dbt_build_olist():
    prepare = BashOperator(
        task_id="prepare_project",
        bash_command=(
            f"rm -rf {WORK} && cp -r {SRC} {WORK} "
            f"&& cd {WORK} && rm -rf target logs dbt_packages .user.yml"
        ),
    )
    deps = BashOperator(
        task_id="dbt_deps",
        bash_command=f"cd {WORK} && {ENV} {DBT} deps",
    )
    freshness = BashOperator(
        task_id="dbt_source_freshness",
        bash_command=f"cd {WORK} && {ENV} {DBT} source freshness",
    )
    build = BashOperator(
        task_id="dbt_build",
        bash_command=f"cd {WORK} && {ENV} {DBT} build",
    )
    prepare >> deps >> freshness >> build


dbt_build_olist()