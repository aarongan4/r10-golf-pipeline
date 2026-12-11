"""Skeleton DAG. Each task is a TODO to build in Phases 1-2."""
from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.python import PythonOperator


def list_new_drive_files(**_):
    """TODO (Phase 1): list new CSVs in the Google Drive inbox folder."""


def copy_to_s3_raw(**_):
    """TODO (Phase 1): copy each file to s3://<bucket>/raw/ and move the original to processed/."""


def validate_and_load(**_):
    """TODO (Phase 2): normalize columns/units, check duplicates by hash, load to PostgreSQL, quarantine bad files."""


with DAG(
    dag_id="r10_ingest",
    start_date=datetime(2026, 1, 1),
    schedule=timedelta(minutes=30),
    catchup=False,
    default_args={"retries": 2, "retry_delay": timedelta(minutes=5)},
) as dag:
    t1 = PythonOperator(task_id="list_new_drive_files", python_callable=list_new_drive_files)
    t2 = PythonOperator(task_id="copy_to_s3_raw", python_callable=copy_to_s3_raw)
    t3 = PythonOperator(task_id="validate_and_load", python_callable=validate_and_load)
    t1 >> t2 >> t3
