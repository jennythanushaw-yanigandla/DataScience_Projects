
# 📊 Hiring Process Analytics 

## 📌 1. Project Overview

This project analyzes a company's hiring process using **Microsoft Excel and statistical techniques**.

The analysis examines hiring outcomes, gender-wise hiring, offered salaries, department-wise recruitment, and post-tier distribution to identify patterns and support data-driven hiring decisions.

## 🎯 2. Problem Statement

The company needs to understand its historical recruitment data, including the number of candidates hired and rejected, salary distribution, department-wise hiring, and post-tier requirements.

The objective is to use statistical analysis and Excel to summarize hiring trends, identify salary outliers, and generate meaningful insights for the hiring department.

## 🎯 3. Project Objectives

- Understand the dataset structure and identify missing values.
- Analyze hired and rejected candidates by gender.
- Calculate the average offered salary overall and by department.
- Create salary class intervals and analyze applicant distribution.
- Visualize department-wise hiring and rejection counts.
- Analyze hiring distribution across different post tiers.
- Identify salary outliers using the IQR method.
- Summarize recruitment patterns through charts, pivot tables, and statistics.

## 📂 4. Dataset Description

- **Dataset:** Hiring Process Analytics (Statistics)
- **File:** `Statistics.xlsx`
- **Records:** 7,168
- **Columns:** 7
- **Date range:** 1 May 2014 – 31 August 2014

| Column               | Description                                |
| -------------------- | ------------------------------------------ |
| `application_id`     | Unique application identifier              |
| `Interview Taken on` | Date and time of the interview             |
| `Status`             | Hiring outcome: Hired or Rejected          |
| `event_name`         | Candidate gender / response                |
| `Department`         | Department for which the candidate applied |
| `Post Name`          | Post or job tier applied for               |
| `Offered Salary`     | Salary offered to the candidate            |

**Missing values:** One missing value was identified in `Offered Salary`. No missing values were found in the other six columns. The dataset contains 7,168 records and 7,167 non-missing salary values.

## 🛠️ 5. Tools & Technologies

- **Spreadsheet Tool:** Microsoft Excel
- **Data Analysis:** Excel formulas and statistical calculations
- **Data Summarization:** Pivot Tables
- **Data Visualization:** Pie charts, bar charts, and other charts
- **Statistical Techniques:** Mean, median, salary class intervals, quartiles, IQR, and outlier detection

## 🔄 6. Project Workflow / Methodology

1. Imported and inspected the hiring dataset in Excel.
2. Reviewed column names, data types, record counts, and missing values.
3. Examined candidate hiring status and gender categories.
4. Calculated the overall average offered salary and department-wise averages.
5. Calculated quartiles and IQR to identify salary outliers.
6. Created salary class intervals and counted applicants in each interval.
7. Built Pivot Tables to summarize hiring by gender, department, and post name.
8. Created charts to visualize department-wise hiring and post-tier distribution.
9. Interpreted the results and documented key hiring insights.

## 📊 7. Exploratory Data Analysis (EDA)

### Dataset Overview

- Total records: **7,168**
- Total columns: **7**
- Hired candidates: **4,697**
- Rejected candidates: **2,471**
- Missing salary values: **1**
- Duplicate rows: **0**

### Hiring Status

| Hiring Status | Candidates | Percentage |
| ------------- | ---------- | ---------- |
| Hired         | 4,697      | 65.53%     |
| Rejected      | 2,471      | 34.47%     |
| **Total**     | **7,168**  | **100%**   |

### Gender Distribution

| Gender / Response | Total Candidates | Hired     |
| ----------------- | ---------------- | --------- |
| Male              | 4,085            | 2,563     |
| Female            | 2,675            | 1,856     |
| Don't want to say | 393              | 268       |
| `-`               | 15               | 10        |
| **Total**         | **7,168**        | **4,697** |

### Key Analysis & Observations

- **Hiring outcome:** 4,697 candidates were hired and 2,471 were rejected.
- **Gender-wise hiring:** 2,563 male candidates and 1,856 female candidates were hired.
- **Department distribution:** Operations had the highest number of applications (**2,771**), followed by Service (**2,055**).
- **Salary distribution:** The average offered salary was **49,983.03**.
- **Salary outliers:** Three high salary values—**200,000, 300,000, and 400,000**—were identified in the workbook's IQR analysis.

## 🧹 8. Data Preprocessing & Data Handling

- **Missing-value identification:** Checked the dataset for missing values and identified **1 missing value** in `Offered Salary`.
- **Duplicate check:** Checked for duplicate records; **0 duplicate rows** were identified.
- **Outlier detection:** Used quartiles and the Interquartile Range (IQR) method to identify unusually high offered salaries.
- **Outlier observations:** The workbook identified **three outlier salary values: 200,000, 300,000, and 400,000**.
- **Data summarization:** Used Pivot Tables to summarize hiring outcomes by gender, department, and post name.

## 📈 9. Statistical Analysis & Salary Class Intervals

### Average Salary

- **Overall average offered salary:** **49,983.03**
- **Median offered salary:** **49,625**
- **Highest department-wise average salary:** General Management – **58,722.09**
- **Lowest department-wise average salary:** Marketing – **48,489.94**

### Department-wise Average Salary

| Department                | Average Offered Salary |
| ------------------------- | ---------------------- |
| General Management        | 58,722.09              |
| Purchase Department       | 52,564.77              |
| Service Department        | 50,629.88              |
| Finance Department        | 49,628.01              |
| Production Department     | 49,448.48              |
| Sales Department          | 49,310.38              |
| Operations Department     | 49,151.35              |
| Human Resource Department | 49,002.28              |
| Marketing Department      | 48,489.94              |

### Salary Outlier Analysis (IQR)

- **Q1:** 25,460.50
- **Q3:** 74,438
- **IQR:** 48,977.50
- **Upper limit:** 147,904.25
- **Lower limit used in the workbook:** 0
- **Identified high outlier values:** 200,000, 300,000, and 400,000

### Salary Class Intervals

| Salary Interval | Number of Applicants |
| --------------- | -------------------- |
| 0–9,999         | 678                  |
| 10,000–19,999   | 732                  |
| 20,000–29,999   | 711                  |
| 30,000–39,999   | 709                  |
| 40,000–49,999   | 781                  |
| 50,000–59,999   | 751                  |
| 60,000–69,999   | 698                  |
| 70,000–79,999   | 734                  |
| 80,000–89,999   | 711                  |
| 90,000–99,999   | 659                  |
| 200,000–209,999 | 1                    |
| 300,000–309,999 | 1                    |
| 390,000–400,000 | 1                    |

## 🔎 10. Hiring & Department Analysis

### Gender-wise Hiring

- Male candidates hired: **2,563**.
- Female candidates hired: **1,856**.
- Candidates who selected “Don't want to say” and were hired: **268**.
- Candidates with `-` as the gender response and hired: **10**.
- Total hired candidates: **4,697**.

### Department-wise Hiring

| Department                | Hired     | Rejected  | Total     |
| ------------------------- | --------- | --------- | --------- |
| Operations Department     | 1,843     | 928       | 2,771     |
| Service Department        | 1,332     | 723       | 2,055     |
| Sales Department          | 485       | 262       | 747       |
| Production Department     | 246       | 134       | 380       |
| Purchase Department      | 230       | 103       | 333       |
| Marketing Department      | 202       | 123       | 325       |
| Finance Department        | 176       | 112       | 288       |
| General Management        | 113       | 59        | 172       |
| Human Resource Department | 70        | 27        | 97        |
| **Total**                 | **4,697** | **2,471** | **7,168** |

### Post-tier / Post-wise Analysis

- Analyzed hiring and rejection counts across **16 post-name categories**.
- **c9:** 1,239 hired and 553 rejected (1,792 total).
- **c5:** 1,182 hired and 565 rejected (1,747 total).
- **i7:** 635 hired and 347 rejected (982 total).
- **i5:** 511 hired and 276 rejected (787 total).
- **b9:** 308 hired and 155 rejected (463 total).

## 📌 11. Key Findings

- The dataset contains **7,168 applications**, with **4,697 hires (65.53%)** and **2,471 rejections (34.47%)**.
- Male candidates accounted for **2,563 hires**, while female candidates accounted for **1,856 hires**.
- The overall average offered salary was **49,983.03**.
- General Management had the highest average offered salary at **58,722.09**.
- Marketing had the lowest department-wise average offered salary at **48,489.94**.
- Operations had the highest application volume with **2,771 candidates**, including **1,843 hires**.
- Service was the second-largest department with **2,055 candidates** and **1,332 hires**.
- The **40,000–49,999** salary interval had the highest applicant count, with **781 candidates**.
- Three high salary outliers were identified: **200,000, 300,000, and 400,000**.
- The c9 and c5 post categories recorded the highest application counts, with **1,792** and **1,747** candidates respectively.

## 📝 12. Conclusion

The project analyzed historical hiring data using Excel and statistical techniques to understand recruitment outcomes, salary patterns, department-wise hiring, and post-tier distribution.

Using Pivot Tables, charts, descriptive statistics, salary class intervals, and IQR-based outlier analysis, the project identified key hiring trends and salary patterns. These insights can help the hiring department review recruitment distribution, understand salary ranges, and support more informed workforce planning.

## 📁 13. Project Files

- `Hiring Process Analytics_Jenny Thanushaw Yanigandla.xlsx` – Excel analysis workbook containing EDA, hiring analysis, average salary calculations, salary class intervals, Pivot Tables, and charts.
- `DataSet/Statistics.xlsx` – original hiring process dataset containing 7,168 application records.
- `Project - Hiring Process Analytics (Statistics).pdf` – project brief describing the hiring analytics case study, analysis questions, and submission requirements.
