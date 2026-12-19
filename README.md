# E-commerce Sales Performance and Customer Behaviour Analysis

## AnalystLab Africa – Week 2 Internship Project | Track 1: Data Analytics

## 1. Project Overview

This project focuses on analysing the sales performance and customer behaviour of an e-commerce business using the Maven Fuzzy Factory dataset.

The main goal is to understand business performance, identify sales trends, evaluate product performance, and generate data-driven recommendations to support better business decisions.

## 2. Project Objectives

- Analyse overall e-commerce sales and revenue.
- Evaluate product performance and profitability.
- Understand website traffic sources and device usage.
- Examine order and refund patterns.
- Identify business insights and provide recommendations.

## 3. Tools and Technologies

- **Microsoft Excel:** Data inspection, cleaning, and preliminary analysis.
- **MySQL:** Data management, SQL queries, and business analysis.
- **Power BI:** Interactive dashboards and data visualisation.

## 4. Datasets

The project uses six datasets:

- Website Sessions
- Website Pageviews
- Orders
- Order Items
- Order Item Refunds
- Products

These datasets provide information about website activity, customer orders, product sales, and refunds.

## 5. Data Preparation

The data preparation process included:

- Inspecting dataset structures and column names.
- Checking missing values and duplicate records.
- Reviewing primary and foreign key fields.
- Checking and correcting data types.
- Converting date and time fields into appropriate formats.
- Creating working tables in MySQL while preserving the original tables.

## 6. SQL Business Analysis

SQL was used to investigate key business questions, including:

- Total number of orders.
- Total product sales revenue.
- Revenue by product.
- Available product information and category limitations.
- Website sessions by marketing source.
- Website sessions by device type.
- Order-to-session analysis.
- Refund amounts and refund records.
- Annual and monthly revenue trends.
- Average order value (AOV).

## 7. Key Results

The analysis produced the following results:

- **Total Orders:** 32,313
- **Total Product Sales Revenue:** $1,938,509.75
- **Average Order Value (AOV):** $59.99
- **Total Refund Amount:** $85,338.69
- **Number of Refund Records:** 1,731
- **Highest Revenue Year:** 2014
- **Highest Revenue Product:** The Original Mr. Fuzzy

## 8. Power BI Dashboard

The interactive dashboard contains two pages:

### Page 1: Sales Overview

- Total Revenue
- Total Orders
- Average Order Value
- Revenue by Year and Month
- Orders by Marketing Source
- Revenue by Product

### Page 2: Product Performance and Profitability

- Total Profit
- Cost of Goods Sold (COGS)
- Units Sold
- Total Refunds
- Monthly Profit Trends
- Product Profitability
- Refund Distribution by Product

## 9. Business Insights and Recommendations

The project highlights several areas for business improvement:

- The Original Mr. Fuzzy contributes the largest share of product revenue.
- Google search is the largest identified marketing traffic source.
- Desktop accounts for a larger share of website sessions than mobile.
- December records the highest aggregated monthly revenue.
- Refunds should be monitored, particularly for products contributing larger refund amounts.
- Marketing performance should be evaluated using conversion and revenue metrics, not traffic volume alone.
- Product-level profitability should guide inventory and marketing decisions.

## 10. Project Limitations

- The available products dataset does not include a product category field, so category-level analysis was not possible.
- The order-to-session ratio should not be interpreted as an exact session conversion rate unless converted sessions are counted distinctly.
- Some dashboard visualisations require further validation against the SQL results.
- Monthly revenue figures combine the same calendar months across multiple years.

## 11. Project Files

This repository contains:

- SQL analysis scripts.
- Data preparation documentation.
- SQL analysis documentation.
- Dashboard documentation.
- Executive summary.
- Business insights and recommendations.
- Data quality assessment.
- Power BI dashboard and screenshots.
- Social media project announcement drafts.

## 12. Conclusion

This project demonstrates how Excel, MySQL, and Power BI can be used together to examine e-commerce performance and customer behaviour.

The analysis provides insights into revenue trends, product performance, marketing traffic, and refunds. These findings can help support more informed business decisions.

**Project completed as part of the AnalystLab Africa Week 2 Internship – Track 1: Data Analytics.**
