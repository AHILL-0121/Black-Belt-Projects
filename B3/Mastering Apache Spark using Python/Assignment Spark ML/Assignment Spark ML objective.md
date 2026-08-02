# Mastering Apache Spark using Python: Spark ML

## Project Objective

This assignment was completed as part of a course to develop proficiency with Apache Spark MLlib — Spark's scalable machine learning library. The goal is to build end-to-end machine learning pipelines for large distributed datasets, applying feature engineering, model training, evaluation, and hyperparameter tuning using Spark's `Pipeline` API.

## Project Overview

As a big data ML engineer, the task involves processing large-scale training and test datasets using Spark's distributed ML capabilities, building reusable pipeline objects, and evaluating model performance using Spark's built-in evaluators.

## Files

- **Notebook:** `Spark_ML_Assignment.ipynb`
- **Datasets:**
  - `train.csv` — Large training dataset (~25 MB)
  - `test.csv` — Test dataset for model evaluation (~9 MB)
- **Saved Model:** `final_spark_ml_model/` — Serialized trained Spark ML Pipeline model
- **Framework:** Apache Spark (PySpark) — Spark MLlib

## Dataset

- **Scale:** Large-scale tabular dataset processed distributedly across Spark partitions
- **Task Type:** Supervised Machine Learning (Classification or Regression)
- **Features:** Numerical and categorical variables requiring feature engineering before model training

## Tasks Completed

### Task 1: Data Loading & Preprocessing

- Loaded `train.csv` and `test.csv` into Spark DataFrames with inferred schemas
- Inspected data quality — checked for null values, data types, and class distributions
- Applied data cleaning transformations using DataFrame API (`fillna`, `dropna`, `withColumn`)

### Task 2: Feature Engineering with Spark MLlib Transformers

Built the feature engineering stage using Spark's Transformer API:

| Transformer | Purpose |
|-------------|---------|
| `StringIndexer` | Encode string/categorical columns into numeric indices |
| `OneHotEncoder` | Convert indexed categories into binary vectors |
| `VectorAssembler` | Combine all feature columns into a single feature vector |
| `StandardScaler` | Normalize numerical features to unit variance |

### Task 3: Pipeline Construction

- Chained all preprocessing transformers and the ML estimator into a unified `Pipeline` object
- Ensured consistent transformation of both training and test data through the same pipeline
- Fitted the pipeline on the training DataFrame using `pipeline.fit(train_df)`

### Task 4: Model Training

Trained Spark MLlib estimators within the pipeline:

| Model | Type |
|-------|------|
| Logistic Regression | Linear classifier/regressor |
| Random Forest Classifier/Regressor | Ensemble tree-based model |
| Gradient Boosted Trees (GBT) | Boosting ensemble model |

### Task 5: Model Evaluation

- Generated predictions on the test set using `model.transform(test_df)`
- Evaluated performance using Spark's evaluator classes:
  - `BinaryClassificationEvaluator` — ROC-AUC for binary classification
  - `MulticlassClassificationEvaluator` — Accuracy, F1, Precision, Recall
  - `RegressionEvaluator` — RMSE, MAE, R² for regression tasks

### Task 6: Hyperparameter Tuning

- Defined a hyperparameter grid using `ParamGridBuilder`
- Applied `CrossValidator` with k-fold cross-validation to identify the best parameter combination
- Selected and retained the best-performing model configuration

### Task 7: Model Persistence

- Saved the final trained pipeline model to `final_spark_ml_model/` using `model.save()`
- Loaded the saved model back using `PipelineModel.load()` to confirm persistence

## Deliverables

- `Spark_ML_Assignment.ipynb` — Complete Spark ML pipeline notebook with feature engineering, model training, evaluation, hyperparameter tuning, and model saving
- `final_spark_ml_model/` — Serialized, production-ready trained Spark Pipeline model

## Skills Demonstrated

- End-to-end Spark MLlib Pipeline construction and execution
- Feature engineering with `StringIndexer`, `OneHotEncoder`, `VectorAssembler`, `StandardScaler`
- Training classification and regression models with Spark MLlib
- Model evaluation using Spark evaluator classes (ROC-AUC, Accuracy, RMSE)
- Hyperparameter tuning with `CrossValidator` and `ParamGridBuilder`
- Model serialization and reloading with Spark's native save/load API
- Large-scale ML on distributed datasets using PySpark
