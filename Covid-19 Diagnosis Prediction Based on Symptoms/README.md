
# 🦠 COVID-19 Diagnosis Prediction Based on Symptoms

## 📌 1. Project Overview

This project analyses patient symptoms and related information to predict COVID-19 test outcomes using machine learning classification models. It includes data cleaning, exploratory data analysis (EDA), feature selection, model training, evaluation, and SQL-based analysis.

The objective is to identify patterns in symptoms and patient information that help distinguish positive and negative COVID-19 test results in the dataset.

## 🎯 2. Problem Statement

The project uses patient information such as cough, fever, sore throat, shortness of breath, headache, age group, sex, and known contact to predict the recorded COVID-19 test result.

**Target variable – `Corona`:**

- `0` – Negative
- `1` – Positive

The prediction target is the dataset's recorded test result; this project is an analytical machine learning exercise, not a clinical diagnostic tool.

## 🎯 3. Project Objectives

- Analyse patient symptoms and COVID-19 test outcomes.
- Clean inconsistent categorical values and handle missing data.
- Explore symptom patterns across positive and negative test results.
- Identify relevant features using the Chi-square feature selection method.
- Train and compare six classification algorithms.
- Evaluate model performance using accuracy, precision, recall, F1-score, and cross-validation.
- Use SQL queries to answer questions about symptoms, age groups, gender, contact history, and monthly positive cases.

## 📂 4. Dataset Description

The project uses the `corona_tested_006.csv` dataset.

| Dataset detail | Value |
|---|---|
| Total records | 278,848 |
| Original columns | 11 |
| Duplicate rows | 0 |
| Date range | 11 March 2020 – 30 April 2020 |

**Main columns include:** `Ind_ID`, `Test_date`, `Cough_symptoms`, `Fever`, `Sore_throat`, `Shortness_of_breath`, `Headache`, `Corona`, `Age_60_above`, `Sex`, and `Known_contact`.

### ⚠️ Missing Values in the Original Dataset

After normalizing the `None` values as missing values, the notebook recorded:

| Column | Missing values |
|---|---:|
| `Cough_symptoms` | 252 |
| `Fever` | 252 |
| `Sore_throat` | 1 |
| `Shortness_of_breath` | 1 |
| `Headache` | 1 |
| `Age_60_above` | 127,320 |
| `Sex` | 19,563 |

### 📊 Original Target Distribution

| Target value | Category | Records | Share |
|---|---|---:|---:|
| 0 | Negative | 260,227 | 93.32% |
| 1 | Positive | 14,729 | 5.28% |
| — | Other | 3,892 | 1.40% |

The notebook replaces `other` with a missing value and fills it using the mode (`negative`). Therefore, the target distribution used after preprocessing is:

| Target value | Category | Records | Share |
|---|---|---:|---:|
| 0 | Negative | 264,119 | 94.72% |
| 1 | Positive | 14,729 | 5.28% |

The processed target is imbalanced, with substantially more negative than positive records.

## 🛠️ 5. Tools & Technologies

- **Programming:** Python
- **Data Manipulation:** Pandas, NumPy
- **Data Visualization:** Matplotlib, Seaborn
- **Machine Learning:** Scikit-learn
- **Classification Algorithms:** Logistic Regression, Decision Tree, Random Forest, XGBoost, K-Nearest Neighbors (KNN), Support Vector Machine (SVM)
- **Feature Selection:** SelectKBest, Chi-square Test
- **Database & Querying:** DuckDB, SQL
- **Development Environment:** Google Colab, Jupyter Notebook

## 🔄 6. Project Workflow / Methodology

1. Loaded the COVID-19 dataset containing 278,848 records and 11 columns.
2. Inspected data types, category distributions, and missing values.
3. Standardized symptom values by converting `TRUE` / `FALSE` variations into lowercase `true` / `false`.
4. Replaced `None` values with missing values and applied mode imputation to selected categorical columns.
5. Replaced the `other` target category with a missing value and filled it with the mode (`negative`).
6. Performed EDA using count plots, a pie chart, and symptom, age-group, gender, and contact comparisons against COVID-19 outcomes.
7. Converted categorical columns into numeric values and removed `Ind_ID` and `Test_date` from the model input.
8. Applied Chi-square feature selection using `SelectKBest`.
9. Split the data into training and testing sets (80:20).
10. Trained six classification models and evaluated their test-set performance.
11. Performed 5-fold cross-validation for Random Forest and XGBoost.
12. Used DuckDB SQL queries to analyse patient symptoms and COVID-19 test records.

## 📊 7. Exploratory Data Analysis (EDA)

The notebook explores the distribution of COVID-19 outcomes, gender, age group, symptoms, and known-contact categories. It also compares symptom and patient-category distributions across positive and negative test results.

### 📈 Key EDA Metrics

**👥 Patient Profile**

| Attribute | Category | Records | Share |
|---|---|---:|---:|
| Sex | Female | 149,721 | 53.69% |
| Sex | Male | 129,127 | 46.31% |
| Age group | 60 or below | 253,023 | 90.74% |
| Age group | Above 60 | 25,825 | 9.26% |
| Known contact | Other | 242,741 | 87.05% |
| Known contact | Abroad | 25,468 | 9.13% |
| Known contact | Contact with confirmed | 10,639 | 3.82% |

**🩺 Symptom Distribution**

| Symptom | Records reporting symptom |
|---|---:|
| Cough | 42,228 |
| Fever | 21,752 |
| Headache | 2,414 |
| Sore throat | 1,926 |
| Shortness of breath | 1,577 |

**🧪 Positive Cases by Symptom**

| Symptom reported | Positive records |
|---|---:|
| Cough | 6,584 |
| Fever | 5,559 |
| Headache | 2,235 |
| Sore throat | 1,526 |
| Shortness of breath | 1,164 |

**📋 COVID-19 Outcome by Sex**

| Sex | Negative | Positive |
|---|---:|---:|
| Female | 142,511 | 7,210 |
| Male | 121,608 | 7,519 |

**👤 COVID-19 Outcome by Age Group**

| Age group | Negative | Positive |
|---|---:|---:|
| 60 or below | 240,498 | 12,525 |
| Above 60 | 23,621 | 2,204 |

**🌍 Positive Cases by Known Contact**

| Known contact | Positive records |
|---|---:|
| Contact with confirmed | 7,318 |
| Other | 5,542 |
| Abroad | 1,869 |

The notebook's visual analysis shows that most records were COVID-19 negative. Among the positive records, the largest group had a known contact recorded as `Contact with confirmed`.

## 🧹 8. Data Preprocessing

- Standardized symptom values to lowercase `true` and `false`.
- Replaced `None` values with missing values.
- Filled missing values in `Fever`, `Sore_throat`, `Shortness_of_breath`, `Headache`, `Age_60_above`, and `Sex` using their respective modes.
- Replaced `other` in `Corona` with a missing value and imputed it using the mode (`negative`).
- Converted symptom columns, `Corona`, `Age_60_above`, and `Sex` into numeric dummy values using `pd.get_dummies()`.
- Encoded `Known_contact` as:
  - `Contact with confirmed` – 1
  - `Abroad` – 2
  - `Other` – 3
- Dropped `Ind_ID` and `Test_date` before model training.

The resulting model dataframe contains **278,848 records and 9 columns** (8 input features and the target), with no missing values.

## 🧠 9. Model Development

The notebook uses `SelectKBest` with the Chi-square test to identify relevant features.

**Six features selected by Chi-square:**

- `Cough_symptoms`
- `Fever`
- `Sore_throat`
- `Shortness_of_breath`
- `Headache`
- `Known_contact`

The model training code defines eight input features by removing only the target column `Corona` from the prepared dataframe. The eight predictors are the five symptoms, `Age_60_above`, `Sex`, and `Known_contact`.

### Classification Models

Six classification algorithms were trained to predict `Corona`:

1. **Logistic Regression** – linear classification model.
2. **Decision Tree Classifier** – tree-based classification model.
3. **Random Forest Classifier** – ensemble of decision trees.
4. **XGBoost Classifier** – gradient-boosting model.
5. **K-Nearest Neighbors (KNN)** – predicts based on nearby data points.
6. **Support Vector Machine (SVM)** – classification model using a decision boundary.

The notebook uses an 80:20 train-test split:

| Dataset | Records |
|---|---:|
| Training set | 223,078 |
| Testing set | 55,770 |
| Input features used for training | 8 |

## 📊 10. Model Evaluation & Results

The following metrics are the notebook's recorded test-set results. Precision, recall, and F1-score refer to the positive class (`Corona = 1`).

| Model | Accuracy | Precision | Recall | F1-score |
|---|---:|---:|---:|---:|
| Logistic Regression | 96.31% | 0.77 | 0.43 | 0.55 |
| Decision Tree | 96.70% | 0.77 | 0.54 | 0.63 |
| Random Forest | 96.72% | 0.77 | 0.54 | 0.63 |
| XGBoost | **96.73%** | 0.77 | **0.54** | **0.64** |
| K-Nearest Neighbors | 96.48% | 0.73 | 0.52 | 0.61 |
| Support Vector Machine | 95.73% | **0.81** | 0.25 | 0.38 |

**🏆 XGBoost achieved the highest test accuracy: 96.73%, and the highest F1-score: 0.64.**

SVM achieved the highest precision (0.81), but its recall was 0.25. XGBoost identified approximately 54.36% of the positive cases in the test set.

### 🔄 5-Fold Cross-Validation Results

| Model | Mean Accuracy |
|---|---:|
| Random Forest | 96.59% |
| XGBoost | 96.51% |

These are the 5-fold cross-validation averages recorded in the notebook and are separate from the test-set results.

## 🔎 11. SQL Analysis & Key Findings

DuckDB was used to answer questions about symptoms, patient groups, and monthly positive cases.

| SQL Analysis | Result |
|---|---:|
| Patients reporting shortness of breath | 1,577 |
| COVID-negative patients with fever and sore throat | 142 |
| Female COVID-negative patients with cough and headache | 69 |
| Patients above 60 with shortness of breath | 292 |

**📅 Positive Cases by Month**

| Month | Positive cases | Rank |
|---|---:|---:|
| April | 8,881 | 1 |
| March | 5,848 | 2 |

The notebook also includes SQL queries to examine common symptoms among positive patients and positive males whose known contact was abroad. Those queries use `COUNT(column)`, which counts non-null values rather than only `true` symptom records, so their outputs are not presented here as symptom-frequency rankings.

## 📝 12. Conclusion

This project demonstrates an end-to-end machine learning workflow for predicting recorded COVID-19 test outcomes using patient symptoms and related information. It includes data preprocessing, EDA, Chi-square feature selection, six classification models, model evaluation, and SQL analysis.

XGBoost achieved the highest test accuracy (**96.73%**) and F1-score (**0.64**) among the six models. Its positive-class precision was **0.77** and recall was **0.54**. Since the processed dataset contains substantially more negative than positive records, accuracy should be interpreted alongside precision, recall, and F1-score.

The model is an educational and analytical prediction project, not a substitute for clinical testing or medical diagnosis.

## 📁 13. Project Files

- `Prediction of COVID_19 Diagnosis based on Symptoms.ipynb` – data cleaning, EDA, feature selection, model training, evaluation, and SQL queries.
- `Dataset/CAP+Project+2+-+corona_tested_006/corona_tested_006.csv` – original COVID-19 patient dataset.
