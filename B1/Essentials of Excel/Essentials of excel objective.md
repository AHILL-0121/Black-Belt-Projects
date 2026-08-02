# Essentials of Excel: City Performance Analysis

## Project Objective

This project was completed as part of a course assignment to apply core Excel skills including formulas, functions, formatting, and data visualization. The goal is to analyze city-level business performance data and derive meaningful insights using Excel's built-in tools.

## Dataset Description

The dataset (`Excel_Assignment_Dataset.xlsx`) contains business performance metrics across multiple cities, including:

| Column | Description |
|--------|-------------|
| City | Name of the city |
| Stores | Number of stores operating in the city |
| Revenue | Total revenue generated |
| Rent | Rent expenses |
| Op.Cost | Operating costs |
| Final Profit | Net profit after expenses |
| Customers | Total number of customers |

## Tasks Completed

### 1. Basic Formulas and Referencing
- Added a new column, **Total Cost**, calculated as `Rent + Op.Cost`.
- Inserted a new row at the bottom of the dataset showing **Grand Totals** for Revenue, Rent, Op.Cost, Final Profit, and Customers.

### 2. Functions
- Added a **Profit % Contribution** column, calculated as `Final Profit / Revenue`, formatted as a percentage.
- Used **AutoSum** to calculate total Revenue and total Customers.
- Used **COUNTA** to count the total number of cities listed in the dataset.

### 3. Formatting
- Applied **Wrap Text** formatting to all column headers for readability.
- Applied **Conditional Formatting** to highlight all rows where Final Profit exceeds 500,000, using a green fill.
- Renamed the worksheet to **"City Performance"**.

### 4. Charts and Visualization
- Created a **Column Chart** comparing City vs Final Profit.
- Added a descriptive chart title and axis labels for clarity.

## Deliverable

The completed workbook includes all applied formulas, formatting, and the final chart, saved as `Excel_Assignment_YourName.xlsx`.

## Skills Demonstrated

- Excel formula construction and cell referencing
- Aggregate functions (SUM, COUNTA)
- Percentage calculations and formatting
- Conditional formatting for data highlighting
- Chart creation and labeling for data visualization