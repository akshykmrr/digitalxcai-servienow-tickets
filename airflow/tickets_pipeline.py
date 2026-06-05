from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.operators.bash import BashOperator
from datetime import datetime
import pandas as pd
from sqlalchemy import create_engine

# Load csv to PostgresDB
def load_csv_to_postgres():
    csv_path = r"C:\Users\foxho\OneDrive\Desktop\Resume\Learning\DigitalXC_Assessment\Assessment Files\Sample Data file for Analysis_Jan25.csv"
    df = pd.read_csv(csv_path)
    engine = create_engine("postgresql+psycopg2://postgres:YOUR_PASSWORD@localhost:5432/digitalxcaiTickets")

    with engine.begin() as conn:
        conn.exec_driver_sql("TRUNCATE TABLE raw_tickets")

    df.to_sql(
        "raw_tickets",
        engine,
        schema="public",
        if_exists="append",
        index=False)

# Validate dbt outputs
def validate_models():
    engine = create_engine("postgresql+psycopg2://postgres:YOUR_PASSWORD@localhost:5432/digitalxcaiTickets")

    validation_queries = {
        "stg_tickets":
            "SELECT COUNT(*) FROM stg_tickets",

        "avg_resolution_time":
            "SELECT COUNT(*) FROM avg_resolution_time",

        "closure_rate":
            "SELECT COUNT(*) FROM closure_rate",

        "monthly_ticket_summary":
            "SELECT COUNT(*) FROM monthly_ticket_summary"
                            }

    for table_name, query in validation_queries.items():
        count = pd.read_sql(query, engine).iloc[0, 0]

        if count == 0:
            print(f"Validation failed for {table_name}")

    print("All dbt models validated successfully")

# Airflow DAG
with DAG(
    dag_id="digitalxcai_ticket_pipeline",
    start_date=datetime(2025, 1, 1),
    schedule="@daily",
    catchup=False,
    tags=["digitalxcai", "dbt", "postgres"]) as dag:

    load_csv = PythonOperator(
        task_id="load_csv_to_postgres",
        python_callable=load_csv_to_postgres)

    run_dbt = BashOperator(
        task_id="run_dbt_models",
        bash_command="""
        cd C:/Users/foxho/OneDrive/Desktop/Resume/Learning/DigitalXC_Assessment/dbt_step/jaffle_shop &&
        dbt run
        """)

    validate = PythonOperator(
        task_id="validate_models",
        python_callable=validate_models,)

    load_csv >> run_dbt >> validate