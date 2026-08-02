# Data Analysis using SQL: Capstone Project

## Project Objective

This capstone project was completed as part of a course to bring together core SQL skills through practical, real-world style queries. The project involves analyzing a hotel aggregator dataset as the primary focus, supported by two smaller helper datasets covering food delivery and retail, to answer realistic business questions using SQL.

## Datasets Used

**Hotel (primary):** `Stay_with_me.xlsx` with three sheets: bookings, hotels, customers

**Food delivery:** `restaurants.csv`, `food_items.csv`, `orders.csv`

**Retail:** `retail_customers.csv`, `retail_orders.csv`

## Tasks Completed

### Hotel Analytics

1. Analyzed the monthly booking trend for 2023.
2. Calculated the average rating for each hotel and identified the highest-rated hotel.
3. Identified the most-booked room types.
4. Examined loyalty status versus booking frequency, showing customer counts and bookings, then filtered to meaningful groups.
5. Identified customers with more than one booking, including their email and phone details.
6. Determined peak booking days of the week.
7. Ranked the top five customers by number of bookings, breaking ties sensibly, and included loyalty status.
8. Identified the city with the most bookings.

### Food Delivery Analysis

1. Counted restaurants by cuisine type.
2. Listed restaurant IDs and item names for non-vegetarian dishes.
3. Counted orders placed on each Monday in September.
4. Calculated weekly order totals for September.

### Food Delivery: Window Functions and CASE Logic

1. Ranked restaurants by the number of items offered.
2. Identified the top three items per restaurant by quantity ordered.
3. Classified customers into spend tiers (low, medium, high) based on total amount spent.
4. Classified delivery speed (fast, medium, slow) and counted fast deliveries.

### Retail Mini Analysis

1. Displayed customer name, order ID, order date, and amount for customers who placed orders.
2. Calculated total amount spent per customer, limited to those who placed orders.
3. Calculated order count per customer, including customers with zero orders.
4. Identified orders placed on or after August 12, 2023.

## Deliverables

- A single SQL file containing all queries, ordered to match the task list, with comments where needed for clarity.
- A folder of query outputs (CSV exports or screenshots) corresponding to each query.
- A one-page summary of insights (6 to 10 bullet points) covering key practical findings.

## Skills Demonstrated

- SQL aggregation and grouping (SUM, COUNT, AVG)
- Date and time-based filtering and trend analysis
- Window functions (RANK, ROW_NUMBER)
- CASE-based classification and tiering logic
- Multi-table joins across relational datasets
- Handling of outer joins for zero-count scenarios
- Query result documentation and insight summarization