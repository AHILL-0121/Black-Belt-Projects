# Advanced ML Algorithms: Rain in Australia Prediction

## Project Objective

This project was completed as part of a course assignment to build a robust rainfall prediction system using advanced ensemble machine learning techniques. The goal is to predict whether it will rain tomorrow in Australia by applying stacking-based ensemble methods on a real-world meteorological dataset, demonstrating the power of combining multiple learners to improve predictive accuracy.

## Project Overview

As a machine learning practitioner, the task involves developing a multi-layered stacking ensemble model that:

- Preprocesses and engineers features from a large-scale weather dataset for Australia
- Trains multiple base learners (e.g., Logistic Regression, Decision Trees, Random Forests, Gradient Boosting)
- Combines base learner predictions using a meta-learner to form the final stacked model
- Evaluates model performance using classification metrics such as accuracy, ROC-AUC, and F1-score

## Dataset

- **Dataset:** Rain in Australia (`rain_australia.csv`)
- **Target Variable:** `RainTomorrow` (Yes/No)
- **Features:** Temperature, humidity, wind speed, atmospheric pressure, cloud cover, and other meteorological indicators across multiple Australian weather stations

## Tasks Completed

### Task 1: Data Preprocessing

- Handled missing values using appropriate imputation strategies (mean/median/mode)
- Encoded categorical variables (e.g., `WindDir`, `RainToday`, `Location`)
- Scaled numerical features using StandardScaler
- Split the dataset into training and testing sets with stratification

### Task 2: Base Learner Training

Trained multiple base classifiers on the training data:

| Model | Role |
|-------|------|
| Logistic Regression | Linear base learner |
| Random Forest | Bagging ensemble base learner |
| Gradient Boosting | Boosting ensemble base learner |
| K-Nearest Neighbors | Instance-based base learner |

### Task 3: Stacking Ensemble

- Generated out-of-fold predictions from each base learner using cross-validation to avoid data leakage
- Used the meta-level predictions as input features for a meta-learner (e.g., Logistic Regression or XGBoost)
- Evaluated the stacked model versus individual classifiers

### Task 4: Model Evaluation

- Compared base models and the stacking ensemble using ROC-AUC, Precision, Recall, and F1-score
- Plotted confusion matrices and ROC curves
- Identified the best-performing configuration

## Deliverables

- A Jupyter Notebook (`stacking_rain_australia.ipynb`) containing end-to-end preprocessing, base model training, stacking implementation, and evaluation
- Visualizations of model performance comparisons and ROC curves

## Skills Demonstrated

- Advanced ensemble learning (Stacking / Blending)
- Cross-validation for unbiased out-of-fold prediction generation
- Handling real-world imbalanced classification problems
- Model evaluation and performance benchmarking
- Feature engineering and preprocessing pipelines
