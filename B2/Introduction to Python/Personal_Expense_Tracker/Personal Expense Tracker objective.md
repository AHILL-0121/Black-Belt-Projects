# Introduction to Python: Personal Expense Tracker

## Project Objective

This project was completed as part of a course assignment to build a command-line Personal Expense Tracker using Python. The goal is to apply foundational programming concepts — including data structures, functions, file I/O, and user interaction — to develop a practical, real-world application for managing and summarizing personal financial records.

## Project Overview

As a Python programming student, the task involves designing and implementing a menu-driven CLI application that allows users to:

- Log new expenses with a category, amount, and description
- View all recorded expenses in a structured format
- Filter and summarize expenses by category
- Calculate total spending across all or selected categories

## File

- **File:** `Personal_Expense_Tracker.py`
- **Language:** Python
- **Type:** Standalone Python script

## Tasks Completed

### Task 1: Expense Data Structure Design

- Modeled each expense as a dictionary with fields: `date`, `category`, `amount`, and `description`
- Stored all expenses in a list of dictionaries for easy iteration and filtering

### Task 2: Core Functionality Implementation

Implemented the following key functions:

| Function | Purpose |
|----------|---------|
| `add_expense()` | Prompt user for expense details and append to the expense list |
| `view_expenses()` | Display all logged expenses in a formatted table |
| `filter_by_category()` | Return and display expenses matching a given category |
| `total_spending()` | Calculate and display total spend, optionally per category |

### Task 3: Menu-Driven CLI Interface

- Designed a looping main menu that presents numbered options (Add, View, Filter, Total, Exit)
- Used `input()` for user selections and validated menu choices
- Ensured the application continues running until the user chooses to exit

### Task 4: Input Validation & Error Handling

- Validated that amount entries are valid positive numbers using `try/except`
- Handled empty inputs gracefully with default values or re-prompts
- Prevented invalid category or option selections from crashing the program

### Task 5: Data Persistence (Optional)

- Implemented file I/O using Python's built-in `open()` to read/write expense records to a text or CSV file
- Loaded existing expenses at startup and saved updated records on exit

## Deliverables

- `Personal_Expense_Tracker.py` — A complete, executable Python script implementing the full expense tracker application

## Skills Demonstrated

- Dictionary and list manipulation for structured data storage
- Function-based modular code design
- Menu-driven CLI application architecture
- User input handling and validation with `try/except`
- File I/O for basic data persistence
- Formatted output using f-strings and tabular display
- Real-world application of foundational Python concepts
