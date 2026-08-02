# Building Your First ML Model: Health Insurance Classification

## Project Objective

This project was completed as part of a course assignment to build an end-to-end machine learning classification pipeline for predicting health insurance outcomes. The goal is to apply statistical analysis (ANOVA) and foundational supervised learning techniques on a real-world health insurance dataset, establishing a complete workflow from raw data to a trained, evaluated model.

## Project Overview

As a machine learning beginner, the task involves building a full ML pipeline that covers:

- Conducting statistical significance testing (ANOVA) to validate feature relevance
- Preprocessing and preparing health insurance data for model training
- Training a baseline classification model
- Evaluating predictions using standard classification metrics

## Dataset

- **Dataset:** Health Insurance (`anova_insurance_health_classification.ipynb`)
- **Target Variable:** Binary insurance classification outcome (e.g., insured vs. not insured / claim vs. no claim)
- **Features:** Age, BMI, number of dependents, smoking status, region, charges, and demographic attributes

## Tasks Completed

### Task 1: Exploratory Data Analysis (EDA)

- Examined dataset shape, data types, and summary statistics
- Identified numerical and categorical variables
- Checked for missing values and outliers using boxplots and histograms

### Task 2: ANOVA & Statistical Testing

- Applied Analysis of Variance (ANOVA) to test the statistical significance of numerical features against the target variable
- Interpreted F-statistics and p-values to determine which features have a meaningful impact on the classification outcome
- Used results to guide feature selection for model training

### Task 3: Data Preprocessing

- Encoded categorical variables using Label Encoding / One-Hot Encoding
- Scaled numerical features using appropriate normalization techniques
- Split data into training and testing sets

### Task 4: Model Training & Evaluation

- Trained a classification model (e.g., Logistic Regression / Decision Tree) as a baseline
- Evaluated performance using:
  - Accuracy Score
  - Confusion Matrix
  - Classification Report (Precision, Recall, F1-score)

## Deliverables

- A Jupyter Notebook (`anova_insurance_health_classification.ipynb`) containing the full pipeline from data loading, EDA, ANOVA testing, preprocessing, model training, and evaluation

## Skills Demonstrated

- Exploratory Data Analysis (EDA)
- Statistical hypothesis testing using ANOVA
- Feature selection based on statistical significance
- Data preprocessing and encoding
- Supervised classification model training and evaluation
