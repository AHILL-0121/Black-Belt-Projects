# Model Interpretability: Fraud Detection Explainability

## Project Objective

This project was completed as part of a course assignment to apply model interpretability techniques to a fraud detection machine learning model. The goal is to move beyond black-box predictions and develop a deep understanding of how and why a model makes its decisions, using state-of-the-art explainability frameworks — a critical requirement for deploying ML in high-stakes domains like financial fraud detection.

## Project Overview

As an ML engineer and data scientist, the task involves:

- Training a classification model on a fraud detection dataset
- Applying global and local interpretability methods to explain model predictions
- Identifying the most influential features driving fraud classification decisions
- Communicating model behavior to both technical and non-technical stakeholders

## Dataset

- **Notebook:** `fraud_detection_interpretability.ipynb`
- **Domain:** Financial Fraud Detection
- **Task Type:** Binary Classification (Fraudulent vs. Legitimate transaction)
- **Target Variable:** `isFraud` (1 = fraud, 0 = legitimate)
- **Features:** Transaction amount, type, account balances (origin and destination), time-step, and engineered behavioral features

## Tasks Completed

### Task 1: Model Training

- Preprocessed the fraud detection dataset (handled class imbalance using SMOTE or class weighting)
- Trained a gradient boosting classifier (e.g., XGBoost, LightGBM, or Random Forest) as the base model
- Evaluated model performance using Precision, Recall, F1-score, and ROC-AUC

### Task 2: Global Interpretability

Applied model-level explanations to understand overall feature contributions:

| Method | Purpose |
|--------|---------|
| Feature Importance (MDI) | Built-in tree-based feature importance |
| Permutation Importance | Model-agnostic, dataset-level feature ranking |
| SHAP Summary Plot | Global feature impact distribution across all predictions |

- Identified the top features most associated with fraudulent behavior
- Plotted SHAP beeswarm and bar summary plots for feature rankings

### Task 3: Local Interpretability

Applied instance-level explanations to understand individual fraud predictions:

- **SHAP Force Plots** — Visualized how each feature pushed a specific prediction toward or away from fraud
- **SHAP Waterfall Plots** — Step-by-step breakdown of feature contributions for individual transactions
- **LIME (Local Interpretable Model-agnostic Explanations)** — Fitted local surrogate models around specific predictions to explain them in an interpretable way

### Task 4: Partial Dependence & Interaction Analysis

- Plotted **Partial Dependence Plots (PDP)** to visualize how individual features affect predicted fraud probability across their value range
- Used **SHAP Interaction Values** to detect feature interaction effects
- Identified non-linear relationships between transaction amount, account balance, and fraud probability

## Deliverables

- `fraud_detection_interpretability.ipynb` — Complete interpretability analysis including model training, SHAP explanations, LIME analysis, and PDP visualizations with business-relevant insights

## Skills Demonstrated

- Machine learning model training for imbalanced classification
- SHAP (SHapley Additive exPlanations) for global and local explanations
- LIME for model-agnostic local interpretability
- Partial Dependence Plots (PDP) for feature effect analysis
- Feature importance ranking and comparison
- Translating model explanations into actionable fraud detection insights
- Responsible AI and explainability for high-stakes ML deployment
