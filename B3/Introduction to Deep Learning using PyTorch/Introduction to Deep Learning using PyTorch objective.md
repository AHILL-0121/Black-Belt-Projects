# Introduction to Deep Learning using PyTorch: Water Quality Prediction

## Project Objective

This project was completed as part of a course assignment to build a deep learning model using PyTorch for predicting water quality. The goal is to apply neural network architectures to a real-world environmental dataset, learning the fundamentals of PyTorch — including tensor operations, model definition, training loops, and evaluation — through a practical binary classification task.

## Project Overview

As a deep learning practitioner, the task involves:

- Loading and preprocessing a water quality dataset
- Designing and implementing a feedforward neural network using PyTorch
- Training the model using backpropagation and gradient descent
- Evaluating the model's performance on a held-out test set
- Iterating on the architecture to improve predictive accuracy

## Dataset

- **Dataset:** `water_quality.csv`
- **Notebook:** `water_quality_prediction.ipynb`
- **Task Type:** Binary Classification (Potable vs. Non-Potable water)
- **Target Variable:** `Potability` (1 = potable, 0 = not potable)
- **Features:** pH, Hardness, Solids (TDS), Chloramines, Sulfate, Conductivity, Organic Carbon, Trihalomethanes, Turbidity

## Tasks Completed

### Task 1: Data Preprocessing

- Loaded the CSV dataset using Pandas and inspected for missing values
- Imputed missing values using mean/median strategy per feature
- Normalized features using StandardScaler or MinMaxScaler
- Converted data to PyTorch tensors and created `TensorDataset` and `DataLoader` objects for batching

### Task 2: Neural Network Architecture

Designed a feedforward neural network with:

| Layer | Details |
|-------|---------|
| Input Layer | 9 input features |
| Hidden Layer 1 | FC → ReLU → Dropout |
| Hidden Layer 2 | FC → ReLU → Dropout |
| Output Layer | FC → Sigmoid (binary output) |

- Used `torch.nn.Module` to define the model class
- Applied Dropout regularization to prevent overfitting
- Used Binary Cross-Entropy Loss (`BCELoss`) as the loss function

### Task 3: Model Training

- Implemented a custom training loop with the Adam optimizer
- Monitored training loss and accuracy across epochs
- Applied learning rate scheduling for stable convergence
- Plotted training loss curves to inspect convergence behavior

### Task 4: Model Evaluation

- Evaluated on the test set using Accuracy, Precision, Recall, and F1-score
- Generated a Confusion Matrix to analyze false positives and negatives
- Compared results with baseline ML models (Logistic Regression, Random Forest)

## Deliverables

- `water_quality_prediction.ipynb` — Complete deep learning pipeline from data preprocessing, model definition, training, and evaluation using PyTorch

## Skills Demonstrated

- PyTorch fundamentals (tensors, autograd, `nn.Module`, `DataLoader`)
- Feedforward neural network design and implementation
- Binary classification with Sigmoid output and BCELoss
- Training loop implementation with backpropagation
- Regularization using Dropout
- Model evaluation with classification metrics and confusion matrix
- Comparative analysis with traditional ML baselines
