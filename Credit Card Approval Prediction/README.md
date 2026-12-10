
# 💳 Credit Card Approval Prediction

## 📌 1. Project Overview

This project explores applicant information and builds machine learning models to predict credit card application outcomes. It combines data cleaning, exploratory data analysis (EDA), classification, model evaluation, and SQL-based business queries.

The objective is to understand applicant characteristics and assess how well classification algorithms distinguish approved and rejected applications.

## 🎯 2. Problem Statement

Financial institutions assess applications using details such as income, education, employment, family information, and asset ownership. This project uses applicant records to classify the application outcome.

**Target variable – `Label`:**
- `0` – Approved
- `1` – Rejected

## 🎯 3. Project Objectives

- Combine applicant details / records with their corresponding application labels.
- Clean missing values and treat annual-income outliers.
- Explore applicant demographics, income, employment, and application outcomes.
- Train and compare four classification algorithms.
- Evaluate model performance using classification metrics and cross-validation.
- Answer applicant-related business questions using SQL.

## 📂 4. Dataset Description

The project uses two source CSV files:

- `Credit_card.csv` – applicant information.
- `Credit_card_label.csv` – application outcome labels.

The datasets are joined using `Ind_ID`.

| Dataset detail | Value |
|---|---:|
| Applicant records | 1,548 |
| Applicant columns | 18 |
| Label column | 1 |
| Combined columns | 19 |
| Duplicate rows found | 0 |

### ⚠️ Missing Values in the Original Merged Data

| Column | Missing values |
|---|---:|
| `Type_Occupation` | 488 |
| `Annual_Income` | 23 |
| `Age` (from `Birthday_count`) | 22 |
| `Gender` | 7 |

### 📊 Target Distribution

| Label | Outcome | Applicants | Share |
|---|---|---:|---:|
| 0 | Approved | 1,373 | 88.7% |
| 1 | Rejected | 175 | 11.3% |

The target classes are imbalanced, with more approved than rejected applications.

## 🛠️ 5. Tools & Technologies

- **Programming:** Python
- **Data Manipulation:** Pandas, NumPy
- **Data Visualization:** Matplotlib, Seaborn, Plotly
- **Machine Learning:** Scikit-learn
- **Classification Algorithms:** Logistic Regression, Decision Tree, Random Forest, XGBoost
- **Preprocessing:** Label Encoding, StandardScaler, Missing Value Imputation, IQR Outlier Treatment
- **Database & Querying:** DuckDB, SQL
- **Development Environment:** Google Colab, Jupyter Notebook

## 🔄 6. Project Workflow / Methodology

1. Loaded the applicant and application-label datasets.
2. Merged both datasets using `Ind_ID`.
3. Inspected data types, descriptive statistics, duplicates, and missing values.
4. Converted `Birthday_count` and `Employed_days` from days into years.
5. Replaced the extreme employment-duration value of 1,001 years with zero.
6. Renamed columns for readability.
7. Imputed missing values and capped annual-income outliers using the IQR method.
8. Performed univariate, bivariate, and Spearman correlation analysis.
9. Encoded categorical features and separated predictors from the target.
10. Split the data into training and testing sets (80:20), scaled the features, and trained four models.
11. Evaluated model predictions and cross-validation scores.
12. Used DuckDB SQL queries to analyse applicant groups and application outcomes.

## 📊 7. Exploratory Data Analysis (EDA)

The notebook includes distributions of applicant demographics and categorical features, age and income comparisons by gender, income by education and occupation, income against employment experience and family size, application outcomes by gender, and a Spearman correlation heatmap.

### 📈 Key EDA Metrics

**👥 Applicant Profile**

| Attribute | Category | Applicants | Share |
|---|---|---:|---:|
| Gender | Female | 980 | 63.3% |
| Gender | Male | 568 | 36.7% |
| Income Type | Working | 798 | 51.6% |
| Education | Secondary / Secondary Special | 1,031 | 66.6% |
| Housing | House / Apartment | 1,380 | 89.1% |
| Marital Status | Married | 1,049 | 67.8% |

**💰 Age and Annual Income**

| Metric | Overall | Female | Male |
|---|---:|---:|---:|
| Mean age (years) | 43.95 | 45.56 | 41.18 |
| Median age (years) | 43 | 44 | 40 |
| Mean annual income | 184,167.46 | 167,762.32 | 212,472.10 |
| Median annual income | 166,500 | 157,500 | 202,500 |

- Overall applicant age ranged from 21 to 68 years.
- After IQR treatment, annual income ranged from 33,750 to 380,250.
- Managers had the highest average annual income among the occupation groups in the cleaned dataset: 252,115.81.

**📋 Application Outcome by Gender**

| Gender | Approved (0) | Rejected (1) |
|---|---:|---:|
| Female | 880 | 100 |
| Male | 493 | 75 |

Within the female applicant group, 10.2% were rejected; within the male applicant group, 13.2% were rejected. These are descriptive results from this dataset, not evidence that gender causes an application outcome.

**🔗 Spearman Correlation Observations**

| Feature Pair | Spearman Correlation |
|---|---:|
| `Family_Members` and `Children` | 0.815 |
| `Age` and `Children` | -0.336 |
| `Annual_Income` and `Years_Employed_Experience` | 0.168 |
| `Annual_Income` and `Label` | 0.006 |

The strongest listed relationship is between family members and number of children. The near-zero correlation between annual income and the target indicates little rank-based association in this dataset.

## 🧹 8. Data Preprocessing

- Converted `Birthday_count` into `Age` and `Employed_days` into `Years_Employed_Experience` by converting day values into years.
- Replaced the 1,001-year employment-duration value with zero.
- Imputed missing annual income with the median (**166,500**).
- Imputed missing age with the mean (**43.95 years**).
- Imputed missing occupation and gender with their modes (**Laborers** and **F**, respectively).
- Applied the IQR method to annual income:
  - Q1: **121,500**
  - Q3: **225,000**
  - IQR: **103,500**
  - Lower limit: **-33,750**
  - Upper limit: **380,250**
  - **73** values above the upper limit were capped at 380,250; no values were below the lower limit.
- Encoded categorical columns using `LabelEncoder`.
- Applied `StandardScaler` to the model features.

The cleaned dataset contains **1,548 records and 19 data columns**, with no missing values.

## 🧠 9. Model Development

Four classification models were trained to predict `Label`:

1. **Logistic Regression** – baseline linear classification model.
2. **Decision Tree Classifier** – learns classification rules from feature splits.
3. **Random Forest Classifier** – combines predictions from multiple decision trees.
4. **XGBoost Classifier** – uses gradient boosting.

The notebook uses an 80:20 train-test split:

| Dataset | Records |
|---|---:|
| Training Set | 1,238 |
| Testing Set | 310 |
| Input Features | 18 |

The model input includes the 18 columns remaining after removing `Label`.

## 📊 10. Model Evaluation & Results

The following are the notebook's recorded test-set results. Precision, recall, and F1-score refer to the rejected class (`Label = 1`).

| Model | Accuracy | Precision | Recall | F1-score |
|---|---:|---:|---:|---:|
| Logistic Regression | 89.68% | 0.00 | 0.00 | 0.00 |
| Decision Tree | 82.58% | 0.26 | 0.38 | 0.31 |
| Random Forest | **92.90%** | **0.86** | 0.38 | **0.52** |
| XGBoost | 91.29% | 0.65 | 0.34 | 0.45 |

**🏆 Random Forest achieved the highest test accuracy: 92.90%.**

### 🔍 Random Forest Confusion Matrix

|  | Predicted Approved (0) | Predicted Rejected (1) |
|---|---:|---:|
| Actual Approved (0) | 276 | 2 |
| Actual Rejected (1) | 20 | 12 |

The Random Forest model correctly classified 276 approved and 12 rejected applications in the test set. It missed 20 rejected applications. Its rejected-class recall was **37.5%** (12 of 32 rejected applications).

### 🔄 Cross-Validation Scores Recorded in the Notebook

| Model | Validation Method | Mean Accuracy |
|---|---|---:|
| Logistic Regression | 10 ShuffleSplit runs | 88.39% |
| Decision Tree | 10 ShuffleSplit runs | 86.03% |
| Random Forest | 5-fold cross-validation | 88.31% |
| Random Forest | 10 ShuffleSplit runs | 92.97% |
| XGBoost | 10 ShuffleSplit runs | 92.03% |

The Random Forest cross-validation results come from two different validation methods, so they are shown separately rather than treated as the same experiment.

## 🔎 11. SQL Analysis & Key Findings

DuckDB was used to query the cleaned applicant dataset.

| SQL Analysis | Result |
|---|---:|
| Highest average income by income type – Commercial Associate | 214,108.77 |
| Female applicants owning both a car and property | 179 |
| Male applicants with at least one family member recorded | 568 |
| Highest annual income among the top five records | 380,250 |
| Married applicants in rejected class (`Label = 1`) | 114 |
| Most common education – Secondary / Secondary Special | 1,031 |
| Married rejected female applicants | 63 |
| Married rejected male applicants | 51 |

**💰 Average Annual Income by Income Type**

| Income Type | Average Annual Income |
|---|---:|
| Commercial Associate | 214,108.77 |
| State Servant | 202,655.17 |
| Working | 178,634.86 |
| Pensioner | 151,981.04 |

These findings describe the records in this project dataset and should not be interpreted as causal or general banking-industry conclusions.

## 📝 12. Conclusion

This project demonstrates an end-to-end credit card application classification workflow, including data merging, cleaning, EDA, model training, evaluation, and SQL analysis.

Random Forest achieved the highest recorded test accuracy (**92.90%**) and the strongest rejected-class F1-score (**0.52**) among the four models. However, its rejected-class recall was **37.5%**, meaning it identified 12 of the 32 rejected applications in the test set. This highlights why accuracy should be considered alongside precision and recall, particularly with an imbalanced target.

The model is an analytical learning project and not for actual credit decision system.

## 📁 13. Project Files

- `New_Project_CreditCard_Approval.ipynb` – data analysis, visualizations, model training, evaluation, and SQL queries.
- `Dataset/Capstone+Project+1/Credit_card.csv` – original applicant dataset.
- `Dataset/Capstone+Project+1/Credit_card_label.csv` – application outcome labels.
- `merged_dataset.csv` – merged applicant and label data.
- `credit_card_cleaned_dataset.csv` – cleaned dataset used for analysis.
