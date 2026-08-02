# Fundamentals of MongoDB: Querying in MongoDB

## Project Objective

This assignment was completed as part of a course to develop hands-on proficiency with MongoDB's query language. The goal is to master the core `find()` API and its associated query operators to retrieve, filter, sort, and project data from MongoDB document collections — the foundational skill for working with any MongoDB-backed application.

## Project Overview

As a database practitioner, the task involves writing a series of MongoDB queries that demonstrate progressively advanced filtering and retrieval techniques, mirroring real-world data access patterns.

## Notebook

- **File:** `Assignment_-_Querying_in_MongoDB.ipynb`
- **Tool:** PyMongo / MongoDB Shell / Compass
- **Database Type:** NoSQL — Document Store

## Tasks Completed

### Task 1: Basic Document Retrieval

- Used `find()` and `findOne()` to retrieve documents from a collection
- Applied projection to return only specified fields (`1` to include, `0` to exclude)
- Excluded the `_id` field where necessary using `{"_id": 0}`

### Task 2: Comparison Operators

Applied MongoDB comparison query operators to filter documents:

| Operator | Usage |
|----------|-------|
| `$eq` | Match exact field value |
| `$ne` | Exclude documents with a specific value |
| `$gt` / `$gte` | Greater than / Greater than or equal |
| `$lt` / `$lte` | Less than / Less than or equal |
| `$in` | Match any value in a list |
| `$nin` | Exclude any value from a list |

### Task 3: Logical Operators

Combined multiple filter conditions using logical operators:

- `$and` — Documents meeting all conditions
- `$or` — Documents meeting at least one condition
- `$not` — Documents where a condition is false
- `$nor` — Documents where none of the conditions are true

### Task 4: Array & Nested Document Queries

- Queried nested documents using **dot notation** (e.g., `"address.city"`)
- Used `$elemMatch` to match documents where at least one array element matches multiple criteria
- Applied `$size` to filter arrays of a specific length
- Used `$all` to match arrays containing all specified elements

### Task 5: Sorting & Limiting Results

- Sorted results in ascending (`1`) and descending (`-1`) order using `.sort()`
- Limited returned documents using `.limit()`
- Used `.skip()` for pagination-style result retrieval

## Deliverables

- `Assignment_-_Querying_in_MongoDB.ipynb` — Jupyter Notebook containing all queries with outputs, explanations, and use-case context for each operator

## Skills Demonstrated

- MongoDB `find()` API with projections
- Comparison, logical, and array query operators
- Dot notation for nested document queries
- Sorting, limiting, and paginating query results
- Building real-world data retrieval patterns using PyMongo
