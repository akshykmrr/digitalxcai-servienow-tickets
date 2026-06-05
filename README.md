## DigitalXC AI - ServiceNow Tickets Analysis

Overview:
The project aims to build an end-to-end automated data pipeline that reads and analyze tickets created by ServiceNow. Objective is to
ingest raw tickets data, transform the data, generate clean datasets, orchestrate the entire process and finally visualize the 
delivery performance metrics that will enhance business decision making.

# Architecture

CSV File -> PostgreSQL (raw_tickets table) -> dbt Transformation layer (staging and marts) -> Analytics ready data -> Superset Dashboard.

# Tools Used

1. PostgreSQL/PostgresDB
2. SQL
3. Python
4. dbt
5. Apache Airflow
6. Apache Superset

# Data Ingestion

The ServiceNow ticket dump was loaded into PostgreSQL as raw_tickets table.

The current Airflow DAG automates the following:
1. CSV ingestion from base folder to PostgreSQL
2. Execute dbt models
3. Validate the execution for successful result

# dbt Models

- Staging Model:
1. stg_tickets - The raw_tickets are cleaned by removing duplicates, normalizing date columns, conversion of UNKNOWN and NULL values
and extract date, month and year from ticket creation date.

- Marts Models:
1. avg_resolution_time - The above stg_tickets is then used as primary input for further transformation. The average resolution time
is calculated by grouping resolution time by Category and Priority.

2. closure_rate - It calculates the ticket closure rate by assignment group.

3. monthly_ticket_summary - This table provides a monthly aggregated summary of Total Tickets, Average Resolution Time and Closure rate.

4. ticket_backlog - It provides the count of open tickets grouped by priority.

# Airflow DAG Workflow

The DAG performs the following tasks:

1. Load CSV data into PostgreSQL
2. Execute dbt transformations
3. Validate generated tables

Tasks in the DAG:
load_csv_to_postgres >> run_dbt_models >> validate_models

# How To Run

Prerequisites:
Make sure the following tools are installed -
PostgreSQL 16+
Python 3.11 or Python 3.12
dbt Core + dbt-postgres
Apache Airflow
Docker Desktop
Git

PostgreSQL Table creation:
1. Open pgAdmin/PostgreSQL and create a database:
 - CREATE DATABASE digitalxcaiTickets;
2. Load the source data. Create a raw_tickets table using the provided schema. Then, import the ServiceNow csv dump into raw_tickets
using pgAdmin Import/Export functionality.
3. Verify import.
 - SELECT COUNT(*) FROM raw_tickets;

Configure dbt:
1. Create a dbt profile file at ~/.dbt/profiles.yml.
Example configuration:
jaffle_shop:
  target: dev
  outputs:
    dev:
      type: postgres
      host: localhost
      port: 5432
      user: postgres
      password: <your_password>
      dbname: digitalxcaiTickets
      schema: public
      threads: 4
2. Run the dbt Models by navigating to the project folder.
 - dbt run
3. Verify generated tables in PostgresDB.

Apache Superset Visualization:
1. Start Superset using Docker
2. Create a PostgreSQL connection with the below details:
Host: host.docker.internal
Port: 5432
Database: digitalxcaiTickets
Username: postgres
Password: <your_password>

Import Dashboard:
1. Navigate to Settings -> Import Dashboards
2. Import superset/DigitalXC_ServiceNow_Dashboard_10.json

Airflow DAG:
1. The DAG performs CSV ingestion into PostgreSQL, dbt model execution and Validation of generated models. The schedule is configured 
to run once every 24 hours.

Author
Akshay Kumar R