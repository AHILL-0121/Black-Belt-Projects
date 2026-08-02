# The Complete Power BI Blueprint: Synergix Solutions Analytics

## Project Objective

This project was completed as part of a course assignment to build a comprehensive Power BI analytics solution for a fictional company, Synergix Solutions. The goal is to help marketing and sales teams understand customer perception, advertising spend efficiency, web traffic trends, and the relationship between units sold, revenue, and online market segments, using DAX formulas and interactive dashboards.

## Project Overview

As a Power BI analyst, the task involves building an end-to-end analytics solution covering:

- Customer perception through product ratings
- Online advertising spend efficiency
- Web traffic trends in Q4 2022
- Relationships between Units Sold, Revenue, and Online Market Segment

DAX formulas are used to create calculated columns and measures, and interactive dashboards are designed using Power BI's visualization tools, with certain analyses intentionally excluding the Date column.

## Tasks Completed

### Task 1: Categorize Online Advertising Spend

Created a new calculated column, **Online_Spend_Category**, in the Online table to bucket each record's Online_Cost into spending categories based on defined thresholds:

| Category | Threshold |
|----------|-----------|
| Low Spend | Less than $1,824.47 |
| Moderate Spend | Between $1,824.47 and $2,655.10 |
| High Spend | Between $2,655.10 and $3,655.66 |
| Very High Spend | Greater than $3,655.66 |

A DAX formula using nested logic (SWITCH/IF) was written to generate this column.

### Task 2: Analyze Customer Feedback Metrics

Used DAX to calculate key customer feedback metrics and visualized them in a matrix, based on the following rating definitions:

- **Good Ratings:** 4-star and 5-star
- **Bad Ratings:** 1-star and 2-star
- **Average Ratings:** 3-star (baseline)
- **Bad Ratings Ratio:** Total Bad Ratings ÷ All Ratings

Sub-tasks completed:

1. **Highest Bad Rating Ratio (by SKU)**: Calculated Bad Ratings ÷ All Ratings per SKU, excluding SKUs with a 100% bad rating to avoid misleading outliers.
2. **Highest Total Good Ratings (by SKU)**: Summed 4-star and 5-star ratings per SKU.
3. **Sales and Marketing Dashboards**: Built interactive dashboards with filters for Product, Region, and Channel, deliberately excluding the Date column.
4. **Units Sold vs. Revenue vs. Online Market Segment**: Visualized relationships using scatter plots, bubble charts, and treemaps to identify correlation and clustering patterns across segments.
5. **Web Traffic Analysis (Q4 2022)**: Analyzed web traffic across October, November, and December 2022 to identify the highest traffic month and any correlation with campaigns or promotions.

## Deliverables

- A Power BI (.pbix) file containing all DAX columns and measures, interactive dashboards, and properly labeled visuals and filters.
- A supporting document detailing the DAX formulas used for Online_Spend_Category, Bad/Good Ratings, and Bad Ratings Ratio, along with sample outputs and key findings.

## Skills Demonstrated

- DAX formula writing for calculated columns and measures
- Conditional categorization logic (SWITCH/nested IF)
- Ratio and aggregation measures
- Interactive dashboard design with filters and slicers
- Data visualization using scatter plots, bubble charts, and treemaps
- Time-based trend analysis