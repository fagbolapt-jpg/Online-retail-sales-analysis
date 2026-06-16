# Online Retail Sales Analysis: SQL Exploratory Data Analysis

An end-to-end data cleaning and exploratory data analysis (EDA) project on an online retail transaction dataset, built entirely in SQL within a Jupyter Notebook. This project covers data understanding, cleaning, validation, revenue analysis, customer analysis, and visualization across 541,909 transaction records.

Completed as part of my AnalystLab internship.

---

##  Project Overview

The goal of this project was to clean a large, messy real-world transaction dataset and extract actionable insights around revenue, customer behavior, product performance, and sales seasonality for an online retail store.

**Dataset:** https://www.kaggle.com/datasets/vijayuv/onlineretail 
**Size:** 541,909 rows × 8 columns (raw)
**Tools:** MySQL, Jupyter Notebook (`ipython-sql`), Excel (visualization)

---

##  Repository Structure

```
online-retail-sales-analysis/
│
├── notebooks/
│   └── retail_eda.ipynb              # Full analysis notebook (cleaning + EDA)
│
├── sql/
│   └── retail_cleaning_eda.sql       # Standalone SQL script (cleaning + queries)
│
├── images/
│   ├── monthly_sales_trend.png
│   ├── top_products_by_revenue.png
│   ├── revenue_per_country.png
│   └── repeat_vs_onetime_customers.png
│
├── data/
│   └── online_retail_clean.csv             # cleaned dataset
│
├── Ecommerce_Summary_Report.docx     # One-page cleaning + insights summary
└── README.md
```

---

##  Data Cleaning Process

| Issue | Description | Fix |
|---|---|---|
| Duplicate rows | 5,268 exact duplicate transactions found | Identified with `ROW_NUMBER()` partitioned across all columns, removed extras |
| Inconsistent formatting | `Country` values had extra whitespace | Standardized using `TRIM()` |
| Inconsistent date format | `InvoiceDate` stored as text (`MM/DD/YYYY HH:MM`) | Converted with `STR_TO_DATE`, column type changed to `DATETIME` |
| Missing values | `CustomerID` missing in ~25% of rows; `Description` missing in a smaller share | `CustomerID` left as-is and excluded from customer-level analysis; `Description` filled with `'Unknown product'` |
| Invalid records | Rows with negative quantity, zero price, unknown product, and blank customer ID | Identified as cancellations/bad-debt adjustments and filtered out of the final cleaned table |

---

##  Key Questions Explored

- How many countries, customers, and unique products does the store serve?
- What is the total revenue, and which countries generate the most/least?
- Which products drive the most revenue vs. sell the highest volume?
- Which customers contribute the most revenue?
- Is the store retaining customers, or are most one-time buyers?
- How does revenue and order volume change across months and days of the week?
- What's the average revenue per country?

---

##  Key Findings

- The cleaned dataset covers **38 countries**, **4,206 unique products**, and **4,373 unique customers**
- **Total revenue: $9,737,069**
- The **United Kingdom** generates by far the highest revenue; **Saudi Arabia** the lowest
- **"Dotcom Postage"** is the top revenue-generating line item; **"World War 2 Gliders Asstd Designs"** is the best-selling product by quantity
- The majority of customers are **repeat buyers**, not one-time purchasers
- Sales activity **peaks in November** and declines through December

---

##  Visualizations

| Chart | Insight |
|---|---|
| Monthly Sales Trend | Revenue pattern across the year, peaking pre-holiday |
| Top Products by Revenue | Highest revenue-generating products |
| Revenue per Country | Geographic concentration of revenue |
| Repeat vs. One-Time Customers | Customer retention split |

*(See `/images` folder for all chart exports)*

---

##  How to Reproduce

1. Clone this repository
2. Import `data/online_retail.csv` into a MySQL database
3. Run the cleaning + analysis script in `sql/retail_cleaning_eda.sql`, or open `notebooks/retail_eda.ipynb` in Jupyter with the `ipython-sql` extension installed
4. Connect to your local database using:
   ```
   %load_ext sql
   %sql mysql+pymysql://username:password@127.0.0.1:3306/e-commerce_analysis
   ```

---

##  Full Report

A one-page summary of cleaning challenges, key findings, and insights is available in [`Ecommerce_Summary_Report.docx`](./Ecommerce_Summary_Report.docx).

---

##  Author

**Patricia Fagbola**
Data Analytics | SQL · Power BI · Python |
fagbola.pt@gmail.com
LinkedIn : https://www.linkedin.com/in/patricia-fagbola-656566387?utm_source=share_via&utm_content=profile&utm_medium=member_android

