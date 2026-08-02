# Recommender Systems with Python: Collaborative Filtering

## Project Objective

This project was completed as part of a course assignment to build a recommender system using collaborative filtering techniques. The goal is to predict user preferences and generate personalized item recommendations based on historical user-item interaction data, demonstrating the core principles and algorithms behind modern recommendation engines used in platforms like Netflix, Amazon, and Spotify.

## Project Overview

As a machine learning practitioner, the task involves:

- Understanding and implementing collaborative filtering from both memory-based and model-based perspectives
- Building a matrix factorization model to learn latent user and item representations
- Evaluating the quality of recommendations using RMSE and ranking metrics
- Generating personalized top-N recommendations for users

## Dataset

- **Notebook:** `collaborative_filtering.ipynb`
- **Files:** `train.csv`, `test.csv`, `article_info.csv`, `sample_submission.csv`
- **Domain:** Content recommendation (articles, products, or media items)
- **Task Type:** Rating Prediction / Collaborative Filtering
- **Target:** Predict user-item interaction scores and generate ranked recommendation lists

## Tasks Completed

### Task 1: Data Exploration & Understanding

- Loaded and explored `train.csv`, `test.csv`, and `article_info.csv`
- Analyzed the user-item interaction matrix for sparsity
- Examined rating distributions, most popular items, and most active users
- Merged article metadata from `article_info.csv` to enrich item understanding

### Task 2: Memory-Based Collaborative Filtering

Implemented user-based and item-based collaborative filtering:

| Method | Description |
|--------|-------------|
| User-Based CF | Find similar users; recommend what similar users liked |
| Item-Based CF | Find similar items; recommend items similar to what the user interacted with |

- Computed cosine similarity and Pearson correlation matrices
- Generated predictions based on weighted neighbor ratings

### Task 3: Model-Based Collaborative Filtering (Matrix Factorization)

- Implemented Singular Value Decomposition (SVD) using the Surprise library or custom implementation
- Learned latent factor representations for users and items
- Optimized using Stochastic Gradient Descent (SGD) with regularization
- Generated rating predictions for the test set

### Task 4: Model Evaluation

- Evaluated primary model performance using **RMSE** (Root Mean Squared Error)
- Compared multiple approaches:

| Method | RMSE |
|--------|------|
| User-Based CF | — |
| Item-Based CF | — |
| SVD Matrix Factorization | — |

- Saved final predictions to `submission.csv` in the required format
- Plotted RMSE comparison chart (`rmse_comparison.png`) across models

### Task 5: Recommendation Generation

- Generated top-N personalized recommendations for sample users
- Filtered out already-interacted items from recommendations
- Analyzed recommendation diversity and coverage

## Deliverables

- `collaborative_filtering.ipynb` — Complete recommender system implementation with memory-based CF, matrix factorization, evaluation, and recommendation generation
- `submission.csv` — Final rating predictions on the test set
- `rmse_comparison.png` — Visual comparison of model performances

## Skills Demonstrated

- Collaborative filtering (user-based and item-based)
- Matrix factorization using SVD for recommendation
- User-item interaction matrix construction and sparsity analysis
- RMSE-based recommendation system evaluation
- Personalized top-N recommendation generation
- Data manipulation with Pandas for interaction data
- Visualization of model performance comparisons
