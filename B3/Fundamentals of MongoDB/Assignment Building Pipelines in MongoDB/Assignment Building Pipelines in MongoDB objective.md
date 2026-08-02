# Fundamentals of MongoDB: Building Aggregation Pipelines in MongoDB

## Project Objective

This assignment was completed as part of a course to develop mastery of MongoDB's Aggregation Pipeline framework. The goal is to design and execute multi-stage data transformation pipelines that can filter, group, reshape, sort, and join documents — enabling complex analytics and reporting directly within MongoDB without external processing tools.

## Project Overview

As a database engineer, the task involves constructing increasingly complex aggregation pipelines using MongoDB's built-in pipeline stages, mimicking the kind of analytical queries typically handled by SQL `GROUP BY`, `JOIN`, and window functions.

## Notebook

- **File:** `Assignment_completed.ipynb`
- **Tool:** PyMongo / MongoDB Aggregation Framework
- **Database Type:** NoSQL — Document Store

## Tasks Completed

### Task 1: Foundational Pipeline Stages

Applied and combined core pipeline stages:

| Stage | Purpose |
|-------|---------|
| `$match` | Filter documents early in the pipeline (like SQL `WHERE`) |
| `$project` | Reshape documents — include, exclude, or compute new fields |
| `$sort` | Sort documents by one or more fields |
| `$limit` / `$skip` | Control result size and pagination |

### Task 2: Grouping & Aggregation

- Used `$group` with an `_id` expression to group documents by one or more fields
- Applied accumulator operators within `$group`:
  - `$sum` — Calculate totals
  - `$avg` — Compute averages
  - `$min` / `$max` — Find minimum and maximum values
  - `$count` — Count documents per group
  - `$push` — Collect field values into arrays per group

### Task 3: Array Manipulation with `$unwind`

- Applied `$unwind` to deconstruct array fields into individual documents for per-element processing
- Combined `$unwind` with `$group` to compute per-element aggregations
- Handled missing or null arrays gracefully using `preserveNullAndEmptyArrays`

### Task 4: Collection Joins with `$lookup`

- Used `$lookup` to perform left outer joins between collections
- Joined related documents using `localField` / `foreignField` matching
- Applied a pipeline inside `$lookup` (sub-pipeline) for filtered joins

### Task 5: Computed Fields with `$addFields` & `$cond`

- Added new computed fields to documents mid-pipeline using `$addFields`
- Implemented conditional logic using `$cond` (if/then/else) and `$switch` (multi-case)
- Used string, arithmetic, and date operators within `$project` and `$addFields`

### Task 6: Multi-Stage Complex Pipelines

- Chained all stages together into end-to-end analytics pipelines
- Built pipelines answering business questions such as:
  - Top N categories by total revenue
  - Monthly trend of a key metric
  - Cross-collection summary reports using `$lookup` + `$group`

## Deliverables

- `Assignment_completed.ipynb` — Jupyter Notebook with complete multi-stage aggregation pipelines, stage-by-stage explanations, and business-context interpretations of results

## Skills Demonstrated

- MongoDB Aggregation Pipeline design and execution
- Grouping, filtering, sorting, and projecting with pipeline stages
- Accumulator functions (`$sum`, `$avg`, `$push`, `$count`)
- Array deconstruction with `$unwind`
- Cross-collection joins using `$lookup`
- Conditional field computation using `$cond` and `$switch`
- Building end-to-end analytical pipelines for business reporting
