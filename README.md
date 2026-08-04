# End-to-End Modern Data Engineering Pipeline

> An end-to-end modern data engineering project built with **PostgreSQL**, **Databricks**, **Delta Lake**, **dbt**, **Apache Airflow**, and **Power BI**, following the **Medallion Architecture** (Bronze → Silver → Business OBT → Gold).

---

## Architecture

<p align="center">
  <img src="architecture/architecture.png" width="100%">
</p>

---

## Project Overview

This project demonstrates how to build a production-style data platform using modern data engineering best practices.

The pipeline ingests transactional retail data from PostgreSQL, transforms it through the Medallion Architecture using dbt on Databricks, orchestrates workflows with Apache Airflow, and serves analytical datasets to Power BI.

The project focuses on:

- Modern Lakehouse Architecture
- Incremental ELT pipeline
- Data Quality Testing
- Data Lineage
- Workflow Orchestration
- Dimensional Modeling
- Analytics-ready datasets

---

# Technology Stack

| Category | Technology |
|-----------|------------|
| Programming | Python, SQL |
| Data Source | PostgreSQL |
| Storage | AWS S3 (Delta Lake) |
| Compute | Databricks |
| Transformation | dbt |
| Workflow | Apache Airflow |
| Data Quality | dbt Tests |
| Data Modeling | Medallion Architecture |
| Reporting | Power BI |
| Version Control | Git & GitHub |
| Containerization | Docker Compose |

---

# Project Structure

```text
data-project/
│
├── architecture/
│
├── docs/
│   └── setup.md
│
├── dataset/
│
├── airflow/
│   ├── dags/
│   ├── dbt/
│   ├── plugins/
│   └── Dockerfile
│
├── docker-compose.yml
├── pyproject.toml
├── README.md
└── .gitignore
```

---

# Data Pipeline

```text
                PostgreSQL
                     │
                 CDC / Extract
                     │
                     ▼

               AWS S3 Landing

                     │
                     ▼

          Databricks + Delta Lake

       Bronze
          │
          ▼
       Silver
          │
          ▼
     Business OBT
          │
          ▼
        Gold

          ▲
          │

        dbt Models
     Tests • Docs • Lineage

          ▲
          │

     Apache Airflow
Source Freshness → dbt Run → dbt Test

          │
          ▼

     Power BI Dashboard
```

---

# Medallion Architecture

## Bronze Layer

Purpose

- Raw ingestion layer
- Immutable source data
- Historical storage

Examples

- Orders
- Customers
- Products
- Employees
- Stores

---

## Silver Layer

Purpose

- Data cleansing
- Standardization
- Deduplication
- Business rules

Implemented using dbt models.

---

## Business OBT Layer

Purpose

Create a denormalized Operational Business Table (OBT) for downstream analytics.

This layer joins multiple Silver models into a business-friendly dataset.

---

## Gold Layer

Purpose

Create analytics-ready dimensional models.

Example

- Fact Orders
- Sales KPIs
- Business Metrics

---

# dbt Features

This project leverages dbt for:

- Modular SQL models
- Incremental transformations
- Data Quality Tests
- Documentation
- Lineage
- Snapshots (SCD Type 2)

Example workflow:

```text
Bronze

↓

dbt Models

↓

Silver

↓

dbt Models

↓

Business OBT

↓

dbt Models

↓

Gold
```

---

# Apache Airflow Workflow

Airflow orchestrates the complete ELT workflow.

Pipeline

1. Source Freshness
2. dbt Run
3. dbt Test
4. Pipeline Monitoring

---

# Data Quality

Implemented using dbt built-in tests.

Current validations include:

- Unique Keys
- Not Null
- Referential Integrity
- Source Freshness

---

# Analytics

Final datasets are consumed by:

- Power BI
- SQL Analytics
- Business Reporting

Typical KPIs

- Revenue
- Sales by Store
- Product Performance
- Customer Analysis
- Employee Performance

---

# Screenshots

## Airflow DAG

> Add screenshot

```
docs/screenshots/airflow.png
```

---

## dbt Lineage

> Add screenshot

```
docs/screenshots/dbt-lineage.png
```

---

## Power BI Dashboard

> Add screenshot

```
docs/screenshots/powerbi.png
```

---

# Local Setup

Please refer to

```
docs/setup.md
```

---

# Future Improvements

- Great Expectations
- Unity Catalog
- OpenLineage
- CI/CD using GitHub Actions
- Data Observability
- Streaming Pipeline
- Kafka Integration
- Terraform Deployment

---

# Key Skills Demonstrated

- Modern Data Engineering
- Medallion Architecture
- Delta Lake
- Databricks
- Apache Spark
- dbt
- Apache Airflow
- Data Modeling
- Data Warehouse
- ELT Pipeline
- Data Quality
- Docker
- Power BI

---

# Author

**Nguyen Vu**

Senior Data Engineer 

```

---


```markdown
![Python](https://img.shields.io/badge/Python-3.12-blue)
![dbt](https://img.shields.io/badge/dbt-1.11-orange)
![Databricks](https://img.shields.io/badge/Databricks-Lakehouse-red)
![Airflow](https://img.shields.io/badge/Airflow-3.x-017CEE)
![Delta Lake](https://img.shields.io/badge/Delta-Lake-00ADD8)
![License](https://img.shields.io/badge/License-MIT-green)
```