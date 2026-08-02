# Unsupervised ML Models: TapToBuy Customer Segmentation

## Project Objective

This project was completed as part of a course assignment to perform customer segmentation for a fictional e-commerce platform, **TapToBuy**, using unsupervised machine learning techniques. The goal is to identify distinct customer groups based on behavioral and transactional data without predefined labels, enabling data-driven personalization, targeted marketing, and strategic business decisions.

## Project Overview

As a machine learning practitioner, the task involves applying unsupervised learning methods to:

- Explore and preprocess customer behavioral/transactional data
- Apply clustering algorithms to discover natural groupings of customers
- Profile and interpret each customer segment
- Derive actionable business recommendations based on segment characteristics

## Dataset

- **Notebook:** `TapToBuy_Customer_Segmentation.ipynb`
- **Platform:** TapToBuy (fictional e-commerce company)
- **Features:** Customer purchase frequency, recency, monetary value (RFM features), product category preferences, session data, and other behavioral attributes

## Tasks Completed

### Task 1: Data Preprocessing & Feature Engineering

- Loaded and explored the TapToBuy customer dataset
- Handled missing values and outliers
- Engineered RFM (Recency, Frequency, Monetary) features from transactional data
- Scaled features using StandardScaler for distance-based clustering

### Task 2: Optimal Cluster Selection

- Applied the **Elbow Method** (Inertia/WCSS curve) to determine the optimal number of clusters
- Used the **Silhouette Score** to quantitatively evaluate cluster separation and cohesion
- Compared results across different k values

### Task 3: Clustering Model Training

Applied and compared the following unsupervised algorithms:

| Algorithm | Description |
|-----------|-------------|
| K-Means Clustering | Centroid-based partitioning |
| Hierarchical Clustering | Agglomerative dendogram-based grouping |
| DBSCAN (optional) | Density-based clustering for noise detection |

### Task 4: Cluster Profiling & Visualization

- Visualized clusters using 2D PCA (Principal Component Analysis) projections
- Created cluster profile summaries (mean/median values per cluster per feature)
- Labeled segments with descriptive business personas, e.g.:
  - **High-Value Loyal Customers** — frequent buyers with high spend
  - **At-Risk Customers** — previously active but declining engagement
  - **New/Occasional Shoppers** — low frequency but recent activity

### Task 5: Business Insights

- Interpreted each customer segment and mapped it to targeted marketing strategies
- Recommended personalized offers, retention campaigns, or re-engagement tactics per segment

## Deliverables

- A Jupyter Notebook (`TapToBuy_Customer_Segmentation.ipynb`) containing end-to-end unsupervised ML workflow from preprocessing, clustering, evaluation, visualization, and business interpretation

## Skills Demonstrated

- Unsupervised machine learning (K-Means, Hierarchical Clustering)
- RFM feature engineering for customer analytics
- Optimal cluster selection using Elbow Method and Silhouette Score
- Dimensionality reduction with PCA for visualization
- Customer segment profiling and business storytelling
- Translating ML outputs into actionable business strategies
