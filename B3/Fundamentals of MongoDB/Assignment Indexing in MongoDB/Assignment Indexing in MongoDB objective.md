# Fundamentals of MongoDB: Indexing in MongoDB

## Project Objective

This assignment was completed as part of a course to develop a deep understanding of MongoDB indexing strategies. The goal is to implement different types of indexes, analyze their impact on query performance using execution plans, and understand when and how to apply indexing to optimize real-world database workloads.

## Project Overview

As a database practitioner, the task involves creating indexes on MongoDB collections, measuring query execution before and after indexing, and understanding the tradeoffs involved in index design for read-heavy vs. write-heavy workloads.

## Notebook

- **File:** `Assignment_-_Indexing_in_MongoDB.ipynb`
- **Tool:** PyMongo / MongoDB Shell
- **Database Type:** NoSQL — Document Store

## Tasks Completed

### Task 1: Understanding Query Execution Without Indexes

- Executed queries on an unindexed collection
- Used `.explain("executionStats")` to inspect the query plan
- Identified **COLLSCAN** (collection scan) as the default strategy without indexes
- Measured `totalDocsExamined` and `executionTimeMillis` as baseline metrics

### Task 2: Single-Field Index

- Created a single-field ascending index using `create_index([("field", ASCENDING)])`
- Re-ran the same query and confirmed the plan changed from **COLLSCAN** to **IXSCAN** (index scan)
- Compared execution time and documents examined before and after indexing

### Task 3: Compound Index

- Created compound indexes on multiple fields to support multi-condition queries
- Understood the **prefix rule** — compound indexes can satisfy queries using any leading prefix of fields
- Analyzed how field ordering in compound indexes affects query coverage

### Task 4: Unique Index

- Created a unique index to enforce field uniqueness at the database level
- Tested duplicate insertion to confirm MongoDB raises a `DuplicateKeyError`
- Discussed use cases such as enforcing unique email addresses or user IDs

### Task 5: Sparse & TTL Indexes

- Created a **sparse index** that only indexes documents where the indexed field exists (useful for optional fields)
- Implemented a **TTL (Time-To-Live) index** on a datetime field to automatically expire documents after a defined duration
- Discussed use cases: session expiry, log cleanup, and cache invalidation

### Task 6: Index Management

- Listed all indexes on a collection using `index_information()`
- Dropped unused indexes with `drop_index()`
- Discussed the cost of over-indexing on write performance

## Deliverables

- `Assignment_-_Indexing_in_MongoDB.ipynb` — Jupyter Notebook with index creation, execution plan comparisons, and performance analysis for all index types

## Skills Demonstrated

- MongoDB index creation and management (single-field, compound, unique, sparse, TTL)
- Query execution plan analysis using `.explain()`
- Performance benchmarking before and after indexing
- Understanding of COLLSCAN vs. IXSCAN execution strategies
- Compound index prefix rules and field ordering strategies
- Index tradeoff analysis for read vs. write optimization
