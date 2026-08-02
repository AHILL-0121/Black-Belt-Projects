# Foundational ML Algorithms II: Text Classification with Naive Bayes

## Project Objective

This project was completed as part of a course assignment to build a text classification system using the Naive Bayes algorithm. The goal is to demonstrate how probabilistic machine learning models can be applied to natural language data for document or message categorization, forming a strong foundational understanding of NLP-based classification workflows.

## Project Overview

As a machine learning practitioner, the task involves building a complete text classification pipeline that:

- Processes and vectorizes raw text data
- Applies Naive Bayes classifiers for probabilistic text categorization
- Evaluates model performance on classification metrics
- Analyzes model behavior through word probabilities and misclassification patterns

## Dataset

- **Notebook:** `naive_bayes_text_classification.ipynb`
- **Domain:** Natural Language Processing / Text Classification
- **Task Type:** Multi-class or binary text classification (e.g., spam detection, news categorization, sentiment classification)
- **Features:** Raw text documents transformed into numerical representations using bag-of-words or TF-IDF vectorization

## Tasks Completed

### Task 1: Text Preprocessing

- Lowercased text and removed punctuation, stopwords, and special characters
- Applied tokenization and optional stemming/lemmatization
- Prepared clean text corpus for vectorization

### Task 2: Feature Extraction

- Transformed text data using **CountVectorizer** (Bag-of-Words) and/or **TF-IDF Vectorizer**
- Analyzed vocabulary size and most frequent terms
- Split data into training and test sets

### Task 3: Naive Bayes Model Training

Implemented and compared Naive Bayes variants:

| Variant | Best Used For |
|---------|--------------|
| Multinomial Naive Bayes | Word count features (bag-of-words) |
| Bernoulli Naive Bayes | Binary word presence/absence features |
| Gaussian Naive Bayes | Continuous feature distributions |

### Task 4: Model Evaluation

- Evaluated using Accuracy, Precision, Recall, and F1-score
- Generated and interpreted Confusion Matrix
- Identified commonly misclassified text entries
- Analyzed top predictive words per class from learned log-probabilities

## Deliverables

- A Jupyter Notebook (`naive_bayes_text_classification.ipynb`) containing the complete text classification pipeline from preprocessing to model training, evaluation, and interpretation

## Skills Demonstrated

- Natural Language Processing (NLP) preprocessing pipeline
- Text vectorization using Bag-of-Words and TF-IDF
- Probabilistic classification with Naive Bayes
- Multi-class classification evaluation
- Model interpretability through feature probability analysis
- Handling real-world text data
