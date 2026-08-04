# Setup Guide

## Prerequisites

- Docker Desktop
- Python 3.12
- uv
- Git

---

## Clone Repository

git clone https://github.com/xxx/data-project.git

cd data-project

---

## Install Python Dependencies

uv sync

---

## Configure Environment

Copy

.env.example

to

.env

Fill in

- DATABRICKS_HOST
- DATABRICKS_TOKEN

---

## Start Airflow

cd airflow

docker compose up -d

---

## Run dbt

docker exec -it airflow-worker bash

cd /opt/airflow/costco_project

dbt debug

dbt run

dbt test

---

## Access Airflow

http://localhost:8080

username: airflow

password: airflow