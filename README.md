# Online Retail Sales Analysis — SQL Exploratory Data Analysis

## Project Overview

This project explores an online retail transaction dataset using SQL to transform raw sales data into meaningful business insights. The analysis focuses on cleaning and validating transactional records before performing exploratory data analysis (EDA) to understand revenue performance, customer purchasing behaviour, product performance, and seasonal sales trends.

The project was completed entirely in **MySQL** within a **Jupyter Notebook**, with final visualisations created in **Microsoft Excel**.


**Dataset:** https://www.kaggle.com/datasets/vijayuv/onlineretail

**Dataset Size:** 541,909 transaction records × 8 columns

**Tools Used:**
- MySQL
- Jupyter Notebook (`ipython-sql`)
- Microsoft Excel (Charts)

---

# Dashboard & Visualisations

The final analysis includes visualisations showing:

- Monthly sales trend
- Top products by revenue
- Revenue by country
- Repeat vs one-time customers

![Monthly Sales Trend](images/monthly_sales_trend.png)

*(Additional charts are available in the `/images` folder.)*

---

# Business Problem

Retail businesses generate large volumes of transactional data, but poor data quality—including duplicate records, inconsistent formatting, missing values, and invalid transactions—can reduce the reliability of business reporting.

The objective of this project was to prepare a clean analytical dataset and answer key business questions about revenue performance, customer behaviour, product performance, and seasonal sales trends.

---

# Repository Structure

```text
online-retail-sales-analysis/
│
├── notebooks/
│   └── retail_eda.ipynb
│
├── sql/
│   └── retail_cleaning_eda.sql
│
├── images/
│   ├── monthly_sales_trend.png
│   ├── top_products_by_revenue.png
│   ├── revenue_per_country.png
│   └── repeat_vs_onetime_customers.png
│
├── data/
│   └── online_retail_clean.csv
│
├── Ecommerce_Summary_Report.docx
└── README.md
```

---

# Data Preparation

The dataset required several cleaning steps before analysis.

| Data Quality Issue | Action Taken |
|--------------------|--------------|
| Duplicate transactions | Identified using `ROW_NUMBER()` and removed duplicate records |
| Inconsistent country names | Standardised using `TRIM()` |
| InvoiceDate stored as text | Converted using `STR_TO_DATE()` and changed to `DATETIME` |
| Missing CustomerID values | Excluded from customer-level analysis |
| Missing product descriptions | Replaced with **"Unknown product"** |
| Invalid transactions | Removed cancelled orders, bad-debt adjustments, zero-price items and invalid quantities |

These cleaning steps produced a reliable dataset suitable for business analysis.

---

# Analysis Workflow

The project followed the workflow below:

1. Imported the raw dataset into MySQL.
2. Assessed data quality issues.
3. Cleaned and validated the dataset.
4. Performed exploratory data analysis using SQL queries.
5. Exported aggregated results for visualisation in Microsoft Excel.
6. Documented findings and business recommendations.

---

# Business Questions

The analysis answers the following questions:

- How many customers, products and countries are represented?
- Which countries generate the highest and lowest revenue?
- Which products generate the most revenue?
- Which products sell the highest volume?
- Which customers contribute the most revenue?
- Are customers primarily repeat buyers or one-time buyers?
- How does revenue change throughout the year?
- Which days generate the highest sales activity?

---

# Key Findings

- The cleaned dataset contains **38 countries**, **4,206 products**, and **4,373 unique customers**.
- Total revenue reached **$9,737,069** after cleaning.
- The **United Kingdom** generated the highest revenue, indicating that sales are heavily concentrated within the domestic market.
- **Saudi Arabia** generated the lowest revenue.
- **Dotcom Postage** produced the highest revenue of any individual product.
- **World War 2 Gliders Asstd Designs** recorded the highest sales volume, demonstrating that high-volume products are not always the highest revenue generators.
- Most customers placed multiple orders, suggesting a healthy level of repeat purchasing.
- Revenue increased steadily throughout the year, peaking in **November** before declining in **December**, reflecting seasonal purchasing behaviour.

---

# Business Value

This analysis demonstrates how SQL can be used to transform raw transactional data into meaningful business insights. The findings help identify high-performing products, understand customer purchasing behaviour, monitor revenue concentration across markets, and recognise seasonal sales patterns that could support inventory planning and marketing decisions.

---

# Skills Demonstrated

- SQL (MySQL)
- Data Cleaning
- Exploratory Data Analysis (EDA)
- Window Functions
- Aggregate Functions
- Date Functions
- Data Validation
- Business Analysis
- Microsoft Excel
- Data Visualisation
- Technical Documentation

---

# How to Reproduce

1. Clone this repository.
2. Import `online_retail.csv` into MySQL.
3. Execute `retail_cleaning_eda.sql` or open `retail_eda.ipynb`.
4. Connect using:

```python
%load_ext sql
%sql mysql+pymysql://username:password@127.0.0.1:3306/e-commerce_analysis
```

---

# Full Report

A concise summary of the data cleaning process, exploratory analysis, and key business insights is available in **Ecommerce_Summary_Report.docx**.

---

# Author

**Patricia Fagbola**

Aspiring Data Analyst with experience in SQL, Excel, Power BI, and Python.

- Email: fagbola.pt@gmail.com
- LinkedIn: https://www.linkedin.com/in/patricia-fagbola-656566387
