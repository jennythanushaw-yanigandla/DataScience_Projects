
# 🏡 California Housing Dataset Analysis

## 📌 1. Project Overview

This project explores the California Housing Dataset to understand housing characteristics, household income, house values, population distribution, and geographical patterns across California.

Using Python and data visualization techniques, the project performs exploratory data analysis, handles missing values, calculates statistical measures, and examines relationships between housing and location-related features.

## 🎯 2. Problem Statement

The dataset contains information about housing blocks across California, including geographical coordinates, housing age, rooms, bedrooms, population, household income, house values, and ocean proximity.

The objective is to analyze these features, understand their distributions and relationships, and extract meaningful insights about California housing patterns.

## 🎯 3. Project Objectives

- Understand the dataset structure, features, and data types.
- Calculate and interpret the average and median values of numerical features.
- Analyze distributions using appropriate visualizations.
- Explore the relationship between median income and median house value.
- Identify and handle missing values in `total_bedrooms`.
- Examine geographical patterns using latitude and longitude.
- Analyze housing data for the `NEAR OCEAN` category.
- Create a categorical feature based on the number of bedrooms.

## 📂 4. Dataset Description

- **Dataset:** California Housing Dataset
- **File:** `housing+(1).xlsx`
- **Records:** 20,640
- **Columns:** 10
- **Data range:** Housing observations across California

| Column               | Description                                                          |
| -------------------- | -------------------------------------------------------------------- |
| `longitude`          | Geographical longitude of the housing block                          |
| `latitude`           | Geographical latitude of the housing block                           |
| `housing_median_age` | Median age of houses within a block                                  |
| `total_rooms`        | Total number of rooms within a block                                 |
| `total_bedrooms`     | Total number of bedrooms within a block                              |
| `population`         | Total population within a block                                      |
| `households`         | Total number of households within a block                            |
| `median_income`      | Median household income, measured in tens of thousands of US dollars |
| `median_house_value` | Median house value in US dollars                                     |
| `ocean_proximity`    | Categorical location of the housing block relative to the ocean      |

**Missing values:** The `total_bedrooms` column contains 207 missing values. The remaining nine columns have no missing values.

## 🛠️ 5. Tools & Technologies

- **Programming Language:** Python
- **Data Manipulation:** Pandas, NumPy
- **Data Visualization:** Matplotlib, Seaborn
- **Development Environment:** Google Colab, Jupyter Notebook
- **Analysis Techniques:** Exploratory Data Analysis, descriptive statistics, missing-value handling, histogram, KDE plot, scatter plot

## 🔄 6. Project Workflow / Methodology

1. Imported the Excel dataset using Pandas.
2. Inspected the dataset dimensions, column names, data types, and missing values.
3. Calculated descriptive statistics such as mean and median.
4. Visualized numerical feature distributions using histograms.
5. Examined relationships between median income and median house value.
6. Identified missing values in `total_bedrooms` and explored deletion and mean-imputation approaches.
7. Created a reusable user-defined function to calculate median values.
8. Analyzed geographical patterns using latitude and longitude.
9. Filtered records where `ocean_proximity` is `NEAR OCEAN`.
10. Created a `total_bedroom_size` category based on bedroom counts.

## 📊 7. Exploratory Data Analysis (EDA)

### Dataset Overview

- Total records: **20,640**
- Total columns: **10**
- Numerical columns: **9**
- Categorical columns: **1**
- Missing values: **207**, all in `total_bedrooms`

### Key Analysis & Observations

- **Median income distribution:** The average `median_income` is **3.87** (approximately $38,707 when expressed in dollars). A histogram with 50 bins was used to examine numerical feature distributions.
- **Housing age distribution:** A histogram with a KDE curve showed that most housing observations fall within the 10–50 age range.
- **Income and house value:** The scatter plot showed a general positive relationship between `median_income` and `median_house_value`. The visualization also compared the patterns across ocean-proximity categories.
- **Geographical distribution:** A latitude-versus-longitude scatter plot used population as point size and median house value as color to explore geographical patterns.
- **Missing bedrooms:** **207 records** have missing values in `total_bedrooms`.

### Descriptive Statistics

| Metric                     | Value       |
| -------------------------- | ----------- |
| Average median income      | 3.8707      |
| Average total bedrooms     | 537.87      |
| Average median house value | $206,855.82 |
| Median housing age         | 29          |
| Median total rooms         | 2,127       |
| Median total bedrooms      | 435         |
| Median population          | 1,166       |
| Median households          | 409         |
| Median income              | 3.5348      |
| Median house value         | $179,700    |

## 🧹 8. Data Preprocessing & Data Handling

- **Missing-value identification:** Used `isnull()` to identify missing values in the dataset.
- **Row deletion:** Used `dropna(subset=["total_bedrooms"])` to create a dataset without records missing bedroom counts. This removes **207 rows**, leaving **20,433 records**.
- **Mean calculation:** Calculated the mean of `total_bedrooms` as **537.87** and explored using it to fill missing values with `fillna()`.
- **Feature creation:** Added a `total_bedroom_size` column to categorize bedroom counts into `small`, `medium`, and `large` groups based on the specified conditions.

## 📈 9. Statistical Analysis & Feature Engineering

### Median Calculation

Calculated the median values of numerical columns using Pandas `median()` and created a reusable user-defined function, `cal_median(data, column_name)`, to calculate the median of a selected column.

### Median Values

| Feature            | Median   |
| ------------------ | -------- |
| Longitude          | -118.49  |
| Latitude           | 34.26    |
| Housing median age | 29       |
| Total rooms        | 2,127    |
| Total bedrooms     | 435      |
| Population         | 1,166    |
| Households         | 409      |
| Median income      | 3.5348   |
| Median house value | $179,700 |

### Bedroom Size Categorization

Created a new feature named `total_bedroom_size`:

- **Small:** 10 or fewer bedrooms
- **Medium:** 11 to 999 bedrooms
- **Large:** More than 1,000 bedrooms

## 🔎 10. Key Findings

- The dataset contains **20,640 housing records** and **10 features**.
- The average median income is **3.8707**.
- The average total bedrooms value is **537.87**.
- The median house value is **$179,700**.
- The `total_bedrooms` column has **207 missing records**.
- The `NEAR OCEAN` category contains **2,658 records**.
- For the `NEAR OCEAN` subset:
  - Mean median income: **4.0058**
  - Median median income: **3.64705**
- The scatter plot indicates a general positive relationship between median income and median house value.

## 📝 11. Conclusion

The project explored California housing data through descriptive statistics, data visualization, missing-value analysis, geographical analysis, and feature creation.

The analysis identified important patterns in household income, house values, housing age, and ocean proximity. It also demonstrated practical data-handling techniques, including missing-value detection, row deletion, mean calculation, median calculation, and the creation of a reusable Python function.

## 📁 12. Project Files

- `California_Housing_Dataset.ipynb` – data inspection, exploratory data analysis, descriptive statistics, missing-value handling, geographical analysis, and feature creation.
- `Dataset/housing+(1).xlsx` – original California Housing dataset.
