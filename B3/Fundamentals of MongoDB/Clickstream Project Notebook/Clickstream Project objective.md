# Fundamentals of MongoDB: Clickstream Analytics Project

## Project Objective

This project was completed as part of a course assignment to apply MongoDB querying and aggregation skills to a real-world, large-scale e-commerce clickstream dataset. The goal is to analyze user navigation behavior, session patterns, and product interaction data to extract meaningful business insights using MongoDB's Aggregation Pipeline framework.

## Project Overview

As a data engineer and analyst, the task involves:

- Loading and exploring a large clickstream dataset in MongoDB
- Designing aggregation pipelines to answer business-specific analytical questions
- Identifying user behavior patterns, popular content areas, and conversion indicators
- Communicating findings through structured query results and summaries

## Notebook

- **File:** `Clickstream_Project.ipynb`
- **Tool:** PyMongo / MongoDB Aggregation Framework
- **Database Type:** NoSQL — Document Store
- **Domain:** E-commerce User Behavior Analytics

## Dataset Overview

The clickstream dataset captures individual user interaction events on an e-commerce platform, including:

- **Session identifiers** — Unique session or user IDs
- **Event types** — Page views, clicks, add-to-cart, purchases
- **Timestamps** — Event datetime for time-based analysis
- **Product/Category data** — Items and categories interacted with
- **Referral sources** — Traffic origin (organic, direct, social, paid)

## Tasks Completed

### Task 1: Data Loading & Exploration

- Connected to MongoDB using PyMongo and loaded the clickstream dataset
- Explored the document schema, field names, and sample records
- Checked data volume, unique sessions, unique users, and event type distribution

### Task 2: Traffic & Session Analysis

- Computed total sessions and unique users over the dataset timeframe
- Identified peak traffic hours and days using time-based grouping (`$hour`, `$dayOfWeek`)
- Segmented sessions by referral source to determine the top traffic channels

### Task 3: Product & Category Engagement

- Identified the most viewed product categories and individual products
- Calculated click-through rates from product listing to product detail pages
- Ranked top-performing items by total interaction frequency

### Task 4: Conversion Funnel Analysis

- Modeled the e-commerce funnel stages: View → Add to Cart → Purchase
- Computed drop-off rates at each funnel stage per session
- Identified which categories or products have the highest conversion rates

### Task 5: User Behavior Segmentation

- Grouped users/sessions by behavioral characteristics (bounce vs. engaged, browser, device)
- Identified power users (high session frequency, high interaction depth)
- Compared behavior patterns across referral sources

## Deliverables

- `Clickstream_Project.ipynb` — End-to-end clickstream analytics notebook using MongoDB aggregation pipelines, with annotated queries and business insight summaries

## Skills Demonstrated

- MongoDB query and aggregation framework applied to large-scale event data
- Time-series analysis using MongoDB date operators
- Funnel analysis and drop-off rate computation
- User segmentation and behavioral pattern identification
- Multi-stage pipeline design for complex analytical reporting
- Translating raw clickstream events into actionable e-commerce insights
