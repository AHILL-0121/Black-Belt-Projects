# Mastering Apache Spark using Python: RDD Operations

## Project Objective

This assignment was completed as part of a course to develop foundational proficiency with Apache Spark's core distributed data abstraction — Resilient Distributed Datasets (RDDs). The goal is to understand how Spark distributes data and computation across a cluster, practice essential RDD transformations and actions, and build a strong conceptual foundation before advancing to higher-level Spark APIs.

## Project Overview

As a big data engineer, the task involves creating RDDs from various sources, applying the full range of transformations and actions, and understanding Spark's lazy evaluation model and execution DAG.

## Notebook

- **File:** `Assignment_RDD_Final.ipynb`
- **Framework:** Apache Spark (PySpark)
- **API Level:** Low-level RDD API

## Tasks Completed

### Task 1: Creating RDDs

- Created RDDs from Python lists using `sc.parallelize()`
- Loaded external text and CSV data into RDDs using `sc.textFile()`
- Controlled the number of partitions for parallelism tuning

### Task 2: Core Transformations

Applied lazy transformations that build the computation DAG:

| Transformation | Description |
|---------------|-------------|
| `map()` | Apply a function to every element |
| `flatMap()` | Apply a function returning a list, flattening the results |
| `filter()` | Retain elements satisfying a condition |
| `distinct()` | Remove duplicate elements |
| `sortBy()` | Sort RDD elements by a key function |
| `reduceByKey()` | Aggregate values by key using a binary function |
| `groupByKey()` | Group all values for each key |

### Task 3: Actions (Triggering Execution)

Triggered the computation DAG with actions:

| Action | Description |
|--------|-------------|
| `collect()` | Return all elements to the driver |
| `count()` | Count total elements in the RDD |
| `take(n)` | Return the first `n` elements |
| `first()` | Return the first element |
| `reduce()` | Aggregate all elements using a binary function |
| `saveAsTextFile()` | Write RDD contents to disk |

### Task 4: Pair RDD Operations

- Created key-value Pair RDDs using `map()` with tuple output
- Used `mapValues()`, `keys()`, and `values()` for targeted transformations
- Applied `join()`, `leftOuterJoin()`, and `cogroup()` to combine Pair RDDs
- Used `countByKey()` to count occurrences per key

### Task 5: Classic Use Case — Word Count

- Implemented the canonical Spark Word Count pipeline:
  1. `flatMap()` to tokenize lines into words
  2. `map()` to create `(word, 1)` pairs
  3. `reduceByKey()` to sum counts per word
  4. `sortBy()` to rank words by frequency

### Task 6: Lazy Evaluation & DAG

- Demonstrated that transformations do not execute until an action is called
- Used `toDebugString()` to inspect the RDD lineage and DAG structure
- Discussed Spark's fault tolerance through RDD lineage recomputation

## Deliverables

- `Assignment_RDD_Final.ipynb` — Jupyter Notebook with all RDD operations demonstrated, including transformations, actions, Pair RDDs, and the classic Word Count example

## Skills Demonstrated

- RDD creation from collections and external data sources
- Core RDD transformations (`map`, `flatMap`, `filter`, `reduceByKey`, `groupByKey`)
- Triggering execution with actions (`collect`, `count`, `reduce`)
- Pair RDD operations and key-value data processing
- Spark lazy evaluation model and DAG-based execution
- Classic distributed computing patterns (Word Count)
