FROM apache/airflow:2.10.5-python3.12

RUN pip install --no-cache-dir google-cloud-storage google-cloud-bigquery

# dbt lives in its own venv so it can't conflict with Airflow's dependencies
RUN python -m venv /home/airflow/dbt_venv \
 && /home/airflow/dbt_venv/bin/pip install --no-cache-dir \
      "dbt-core==2.0.0rc15" "dbt-bigquery==1.10.3"