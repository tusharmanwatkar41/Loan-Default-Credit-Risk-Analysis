# 🏦 Loan Default & Credit Risk Analysis

### End-to-End Data Analytics Project | Excel • Python • MySQL • Power BI

---

## 📌 Project Overview

Loan Default & Credit Risk Analysis is an end-to-end data analytics project designed to explore loan repayment patterns and identify factors associated with loan defaults.

This project analyzes customer and loan-related information, including income, credit score, loan amount, age, employment type, education and loan purpose.

By using Excel, Python, MySQL and Power BI, the project transforms raw loan data into meaningful analysis, visualizations and business insights.

## 🎯 Project Objectives

- Analyze overall loan portfolio performance.
- Calculate total loans and loan default rates.
- Identify customer segments with higher default rates.
- Examine the relationship between credit scores and loan defaults.
- Compare income and loan amounts across default categories.
- Analyze default patterns by employment type, education and loan purpose.
- Develop an interactive dashboard to communicate key findings.

## 📂 Dataset Information

| Attribute | Details |
|---|---|
| Dataset Name | Loan Default Prediction |
| Data Source | Kaggle |
| Total Records | 255,347 |
| Total Columns | 18 |
| Data Format | CSV |
| Analysis Type | Exploratory & Descriptive Analysis |

**Dataset Source:** [Loan Default Prediction – Kaggle](https://www.kaggle.com/datasets/nikhil1e9/loan-default)

## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Microsoft Excel | Data inspection and initial cleaning |
| Python | Data cleaning, EDA and analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | SQL querying and data analysis |
| Power BI | Interactive dashboard development |
| GitHub | Project hosting and documentation |

## 🔄 Project Workflow

### 01. Data Collection & Excel – Data Cleaning

- Downloaded the loan dataset from Kaggle.
- Inspected the dataset structure and columns.
- Checked duplicate records.
- Checked missing values.
- Reviewed column data types.
- Applied filters and formatted the dataset.

### 02. Python – Data Cleaning & Exploratory Data Analysis (EDA)

- Imported Pandas, NumPy, Matplotlib and Seaborn.
- Loaded and explored the dataset.
- Checked missing values and duplicate records.
- Calculated loan default counts and percentages.
- Analyzed age, income, credit score and loan amount.
- Performed category-wise default analysis.
- Examined numerical correlations.
- Created distribution charts and a correlation heatmap.
- Exported the cleaned dataset for SQL analysis.

### 03. MySQL – SQL Data Analysis

- Created the project database.
- Imported the cleaned dataset into MySQL.
- Calculated total loans and average loan amounts.
- Analyzed defaulted and non-defaulted loans.
- Calculated the overall loan default rate.
- Performed employment-wise and education-wise analysis.
- Analyzed loan purpose and age groups.
- Compared credit scores, income and loan amounts by default status.
- Applied SQL concepts including:
  - SELECT, WHERE and ORDER BY
  - GROUP BY and HAVING
  - Aggregate Functions
  - CASE Statements
  - Subqueries
  - Common Table Expressions (CTEs)
  - Window Functions

### 04. Power BI – Dashboard & Visualization

- Developed KPI cards to monitor loan performance.
- Visualized defaulted and non-defaulted loans.
- Analyzed loan purpose and employment categories.
- Compared credit score and education categories.
- Added interactive slicers and filters.
- Designed an interactive dashboard to present key findings.

## 📊 Key Business Questions

1. What is the total number of loans?
2. What percentage of loans are defaulted?
3. Which employment categories have higher default rates?
4. How do credit scores differ between defaulted and non-defaulted customers?
5. How do average income and loan amounts vary by default status?
6. Which loan purposes have comparatively higher default rates?
7. How does loan default behavior vary across age groups?

## 📁 Repository Structure

```text
Loan-Default-Credit-Risk-Analysis/
│
├── Dataset/
│   └── Loan_Default_Cleaned.csv
│
├── Excel/
│   └── Loan_Cleaning.xlsx
│
├── Python/
│   └── Loan_Analysis.ipynb
│
├── SQL/
│   └── Loan_Risk_Analysis.sql
│
├── PowerBI/
│   ├── Loan_Default_Credit_Risk_Dashboard.pbix
│   └── Dashboard.png
│
└── README.md
```

## 💡 Business Value & Insights

This analysis helps explore loan default patterns and identify customer and loan characteristics associated with higher default rates.

The findings can support:

- Better understanding of loan portfolio performance.
- Identification of customer segments with higher default rates.
- Improved monitoring of credit risk indicators.
- Data-driven discussions around lending and risk assessment.

## 🏁 Conclusion

This project demonstrates an end-to-end data analytics workflow, from data collection and cleaning to exploratory data analysis, SQL-based analysis and interactive dashboard development.

It showcases practical skills in data preparation, Python programming, SQL querying, data visualization and business intelligence.

## ⚠️ Disclaimer

This dataset is intended for educational and analytical purposes. It does not represent actual bank customer records. The analysis identifies patterns and associations, not causal relationships, and should not be used as the sole basis for real-world lending decisions.

---

**Project Category:** Data Analytics | Credit Risk Analysis

**Tools:** Excel | Python | MySQL | Power BI | GitHub
