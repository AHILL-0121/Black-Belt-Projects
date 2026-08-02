# Mastering Apache Spark using Python: Spark DataFrames

## Project Objective

This assignment was completed as part of a course to develop proficiency with Apache Spark's high-level structured DataFrame API. The goal is to perform distributed data processing using Spark DataFrames — enabling efficient, schema-aware transformations on large datasets with an API that closely resembles Pandas while leveraging Spark's distributed execution engine.

## Project Overview

As a big data engineer, the task involves loading real-world data into Spark DataFrames, applying structured transformations and aggregations, and understanding how Spark's Catalyst optimizer executes DataFrame operations efficiently.

## Files

- **Notebook:** `Assignment-DataFrames-completed.ipynb`
- **Dataset:** `ind-ban-comment.csv` (India vs Bangladesh cricket match commentary dataset)
- **Framework:** Apache Spark (PySpark) — DataFrame API

## Dataset

- **File:** `ind-ban-comment.csv`
- **Domain:** Cricket — India vs Bangladesh match commentary
- **Content:** Ball-by-ball commentary records including over number, ball, runs scored, wickets, commentary text, and match event metadata

## Tasks Completed

### Task 1: Loading Data into Spark DataFrames

- Loaded `ind-ban-comment.csv` into a Spark DataFrame using `spark.read.csv()` with header and schema inference
- Inspected the schema using `df.printSchema()` and `df.show()`
- Checked dataset shape using `df.count()` and `len(df.columns)`

### Task 2: DataFrame Transformations

Applied structured column-level operations:

| Operation | Method |
|-----------|--------|
| Select columns | `df.select()` |
| Filter rows | `df.filter()` / `df.where()` |
| Add computed columns | `df.withColumn()` |
| Rename columns | `df.withColumnRenamed()` |
| Drop columns | `df.drop()` |
| Remove duplicates | `df.distinct()` / `df.dropDuplicates()` |

### Task 3: Aggregations & Grouping

- Used `df.groupBy()` with aggregate functions to compute match statistics:
  - Total runs per over
  - Number of wickets per innings
  - Most frequent commentary keywords
- Applied Spark SQL functions from `pyspark.sql.functions`:
  - `sum()`, `avg()`, `count()`, `max()`, `min()`

### Task 4: Filtering & Conditional Logic

- Filtered specific match events (e.g., wickets, boundaries, extras)
- Used `when()` and `otherwise()` from `pyspark.sql.functions` for conditional column creation
- Applied `.isin()` and `.like()` for flexible value matching

### Task 5: Sorting & Ranking

- Sorted DataFrames by run count and over number using `df.sort()` / `df.orderBy()`
- Applied descending sort using `desc()` function

### Task 6: Schema & Type Management

- Defined explicit schemas using `StructType` and `StructField`
- Cast column types using `.cast()` for correct numeric and string handling

## Deliverables

- `Assignment-DataFrames-completed.ipynb` — Complete Spark DataFrame notebook applied to cricket commentary data, covering loading, transformation, aggregation, filtering, and sorting operations

## Skills Demonstrated

- Spark DataFrame creation from CSV with schema inference and manual schema definition
- Column-level operations (`select`, `withColumn`, `filter`, `drop`)
- GroupBy aggregations with Spark SQL functions
- Conditional column logic using `when()` / `otherwise()`
- Sorting and ranking distributed DataFrames
- Applied data analysis on real-world cricket commentary data using PySpark
