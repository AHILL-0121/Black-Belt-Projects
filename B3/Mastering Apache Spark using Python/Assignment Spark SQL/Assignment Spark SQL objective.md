# Mastering Apache Spark using Python: Spark SQL

## Project Objective

This assignment was completed as part of a course to develop proficiency with Spark SQL — Apache Spark's module for structured data processing using standard SQL syntax. The goal is to query large distributed datasets using familiar SQL statements within the Spark ecosystem, enabling analysts and engineers to leverage SQL skills at big data scale.

## Project Overview

As a big data engineer and analyst, the task involves registering Spark DataFrames as temporary SQL views, writing complex SQL queries against them, and understanding how Spark SQL integrates with the DataFrame API for flexible, high-performance distributed data analysis.

## Files

- **Notebook:** `Spark_SQL_Assignment.ipynb`
- **Datasets:**
  - `train.csv` — Food delivery demand dataset (primary analytical dataset)
  - `fulfilment_center_info.csv` — Metadata about fulfilment/delivery centers
  - `meal_info.csv` — Metadata about meal categories and types
- **Framework:** Apache Spark (PySpark) — Spark SQL

## Dataset

- **Domain:** Food Delivery Demand Forecasting
- **`train.csv`:** Weekly food delivery orders per meal per center, including checkout price, base price, emails sent, homepage features, and order counts
- **`fulfilment_center_info.csv`:** Center type, region code, operational area, city code
- **`meal_info.csv`:** Meal category and cuisine type

## Tasks Completed

### Task 1: Creating SQL Views

- Loaded all three CSVs into Spark DataFrames
- Registered each DataFrame as a temporary SQL view using `createOrReplaceTempView()`
- Ran initial `SELECT *` and `COUNT(*)` queries to validate data loading

### Task 2: Basic SQL Queries

- Filtered delivery records by center type, region, and date range using `WHERE` clauses
- Sorted results using `ORDER BY` with `ASC` / `DESC`
- Selected specific columns and renamed them using `AS` aliases

### Task 3: Aggregation Queries

Used `GROUP BY` with aggregate functions to compute business KPIs:

| Query | Purpose |
|-------|---------|
| Total orders per fulfillment center | Center performance ranking |
| Average checkout price per meal category | Pricing analysis |
| Weekly order trend | Time-series demand insight |
| Top N meals by order volume | Menu popularity |

### Task 4: Multi-Table Joins

- Joined `train` with `fulfilment_center_info` on `center_id` to enrich order data with center metadata
- Joined with `meal_info` on `meal_id` to add cuisine type and category to order records
- Executed multi-table JOINs (inner, left outer) to build a unified analytical view

### Task 5: Subqueries & CTEs

- Used **subqueries** in `WHERE` and `FROM` clauses for filtered aggregations
- Wrote **Common Table Expressions (CTEs)** using `WITH ... AS (...)` for readable multi-step logic
- Applied `HAVING` to filter post-aggregation results

### Task 6: Spark SQL vs. DataFrame API

- Demonstrated equivalent operations using both Spark SQL and the DataFrame API
- Discussed readability, performance, and use-case preferences for each approach

## Deliverables

- `Spark_SQL_Assignment.ipynb` — Jupyter Notebook with all SQL queries executed against food delivery datasets, covering filtering, aggregation, joins, subqueries, and CTEs with business-context interpretations

## Skills Demonstrated

- Spark SQL for distributed data querying
- Registering DataFrames as temporary SQL views
- SQL aggregation (`GROUP BY`, `HAVING`, aggregate functions)
- Multi-table `JOIN` operations (INNER, LEFT OUTER)
- Subqueries and Common Table Expressions (CTEs)
- Time-series and demand trend analysis using SQL
- Comparing Spark SQL and DataFrame API approaches
