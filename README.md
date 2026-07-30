# Retail ETL and SQL Analysis

A small data-engineering project that downloads a retail-orders dataset,
transforms it with pandas, loads it into a relational database, and answers
sales and profitability questions with SQL.

## Pipeline

```text
Kaggle dataset -> notebook extraction -> pandas cleaning
               -> SQLAlchemy load -> analytical SQL queries
```

## Transformations

- Standardizes column names
- Normalizes missing and unknown values
- Converts order dates to a date type
- Derives discount, sale-price, and profit fields
- Removes columns no longer needed for analysis

## Analysis

`sql/analysis_queries.sql` contains queries covering top-selling products,
regional performance, category performance, and month-over-month comparisons.

## Tech stack

- Python and Jupyter
- pandas
- Kaggle API
- SQLAlchemy
- SQL

## Setup and usage

1. Create an isolated Python environment.
2. Install Jupyter, pandas, Kaggle, and SQLAlchemy.
3. Configure Kaggle credentials outside the repository.
4. Run `notebooks/etl_pipeline.ipynb`.
5. Run `sql/analysis_queries.sql` against the populated database.

The repository intentionally does not contain Kaggle credentials or a generated
database.

## Project status

**Course/portfolio project.** The transformation notebook and analysis queries
are present, but dependency metadata, automated tests, and a portable database
configuration are not yet included.

## Screenshot / demo

Add a sanitized pipeline run and a compact dashboard or table for three key
queries.

## Future improvements

- Add `requirements.txt` or `pyproject.toml`
- Parameterize database configuration through environment variables
- Convert notebook transformations into tested Python modules
- Add data-quality checks and idempotent loads
- Document dataset URL, license, row counts, and schema
- Add orchestration with Prefect, Dagster, or Airflow
