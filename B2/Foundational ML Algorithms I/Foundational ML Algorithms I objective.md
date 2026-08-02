# Foundational ML Algorithms I: NYC Taxi Trip Duration Prediction

## Project Objective

This project was completed as part of a course assignment to predict the total trip duration of taxi rides in New York City using foundational supervised machine learning regression algorithms. The goal is to build, evaluate, and compare regression models on a large-scale real-world transportation dataset, demonstrating core ML workflow competencies.

## Project Overview

As a machine learning practitioner, the task involves developing an end-to-end regression solution covering:

- Feature engineering from geospatial and temporal taxi trip data
- Training and evaluating foundational regression models
- Tuning hyperparameters to improve model performance
- Analyzing predictions and understanding model behavior

## Dataset

- **Dataset:** NYC Taxi Trip Duration (`nyc_taxi_trip_duration.ipynb`)
- **Source:** New York City taxi trip records
- **Target Variable:** `trip_duration` (in seconds)
- **Features:** Pickup/dropoff coordinates, datetime, passenger count, vendor ID, store-and-forward flag, and engineered distance/time features

## Tasks Completed

### Task 1: Feature Engineering

- Extracted temporal features from pickup datetime (hour, day of week, month, is_weekend)
- Calculated Haversine distance between pickup and dropoff coordinates
- Derived additional geospatial features (direction/bearing)
- Removed outliers and erroneous records (e.g., zero-distance trips, extreme durations)

### Task 2: Data Preprocessing

- Handled missing values and irrelevant columns
- Applied log transformation to the target variable to reduce skewness
- Encoded categorical features (vendor ID, etc.)
- Split the dataset into training and validation sets

### Task 3: Model Training

Trained and compared the following foundational regression algorithms:

| Model | Type |
|-------|------|
| Linear Regression | Parametric baseline |
| Decision Tree Regressor | Non-parametric tree-based |
| Random Forest Regressor | Ensemble (Bagging) |
| Gradient Boosting Regressor | Ensemble (Boosting) |

### Task 4: Model Evaluation

- Evaluated models using RMSE (Root Mean Squared Error) and R² Score
- Plotted actual vs. predicted trip durations
- Analyzed feature importances from tree-based models

## Deliverables

- A Jupyter Notebook (`nyc_taxi_trip_duration.ipynb`) containing feature engineering, preprocessing, model training, evaluation, and comparison of regression algorithms

## Skills Demonstrated

- Geospatial and temporal feature engineering
- Regression model training and comparison
- Log transformation for skewed targets
- Evaluation using RMSE and R² metrics
- Feature importance analysis
- Handling large-scale real-world datasets
