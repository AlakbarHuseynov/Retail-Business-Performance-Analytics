# Retail Business Performance & Customer Analytics

**A SQL Business Analysis Project by Alakbar Huseynov**

## Overview

This project uses **PostgreSQL** to explore and analyze a retail business database, focusing on sales performance, product revenue, customer behavior, and inventory management. Developed as part of my journey toward becoming an **AI Engineer**, the project allowed me to strengthen my SQL skills and gain practical experience working with structured business data.

Through database exploration and analysis, I investigated business performance, identified patterns, and extracted meaningful insights to support data-driven decision-making.

## Project Structure

The repository is organized into the following directories:

```text
Retail-Business-Performance-Analytics/
│
├── README.md
│
├── Documentation/
│   └── SQL_Analysis_and_Methodology.md
│
├── Excel/
│   ├── CustomerSpendingSegmentation.xlsx
│   ├── InventoryStockStatus.xlsx
│   ├── RevenueByProductCategory.xlsx
│   ├── Top10CustomersBySpending.xlsx
│   ├── Top10ProductsByRevenue.xlsx
│   └── TotalRevenueByMonth.xlsx
│
├── SQL/
│   ├── SQL Project 1 - Advanced SQL analysis.sql
│   ├── SQL Project 1 - Customer behavior analysis.sql
│   ├── SQL Project 1 - Database exploration.sql
│   ├── SQL Project 1 - Inventory investigation.sql
│   ├── SQL Project 1 - Product performance analysis.sql
│   └── SQL Project 1 - Sales performance analysis.sql
│
└── Visualizations/
    ├── CustomerSpendingSegmentation.png
    ├── InventoryStockStatus.png
    ├── RevenueByProductCategory.png
    ├── Top10CustomersBySpending.png
    ├── Top10ProductsByRevenue.png
    └── TotalRevenueByMonth.png
```

## Project Objectives

- Explore database structure, relationships, and data quality.
- Analyze sales performance across time and product categories.
- Identify high-performing products and products with no recorded sales.
- Examine customer spending patterns and purchasing frequency.
- Evaluate inventory levels and identify potential stock issues.
- Translate analytical findings into actionable business recommendations.

## Key Areas of Analysis

- **Database Exploration:** Examining tables, relationships, data types, and data quality.
- **Sales Performance:** Analyzing revenue, monthly performance, and category sales.
- **Product Performance:** Identifying top-performing products and products with zero recorded sales.
- **Customer Behavior:** Investigating spending patterns, purchase frequency, and customer segmentation.
- **Inventory Analysis:** Evaluating stock levels and potential inventory issues.
- **SQL Techniques:** Applying JOINs, CTEs, subqueries, aggregate functions, conditional logic, and window functions.
- **Business Insights:** Interpreting results and developing data-supported recommendations.

## Key Findings

1. **Historical Sales Data:** The database contains 12,000 orders, all recorded in 2004. Therefore, the analysis reflects historical business activity rather than current retail performance.

2. **Monthly Revenue Performance:** December generated the highest monthly net revenue at **202,769.80**, compared with July's **190,953.70**. December recorded approximately 6.19% higher revenue than July.

3. **Customer Purchasing Behavior:** Some registered customers have no recorded purchases, demonstrating the distinction between customer registration and actual purchasing activity.

4. **Product Performance:** Several products have zero recorded sales, highlighting items that may require further investigation.

5. **Data Quality:** The `reorder` table contains no records, preventing reorder-frequency analysis. Additionally, the `address2` field contains NULL values throughout the examined records.

## Business Recommendations

1. **Improve Inventory Management:** Prioritize low-stock products with stronger sales activity for restocking and investigate products with zero recorded sales.

2. **Strengthen Customer Retention:** Identify one-time and occasional buyers for potential retention campaigns while monitoring repeat and high-frequency customers.

3. **Investigate Sales Patterns:** Examine additional years of sales data to determine whether December's higher revenue reflects a recurring seasonal pattern.

## Excel Visualizations

SQL query results were exported to CSV files and analyzed using **Microsoft Excel** to create six visualizations covering different aspects of retail business performance.

### 1. Monthly Revenue Trend

![Monthly Revenue Trend](Visualizations/TotalRevenueByMonth.png)

### 2. Top 10 Products by Revenue

![Top 10 Products by Revenue](Visualizations/Top10ProductsByRevenue.png)

### 3. Revenue by Product Category

![Revenue by Product Category](Visualizations/RevenueByProductCategory.png)

### 4. Top 10 Customers by Spending

![Top 10 Customers by Spending](Visualizations/Top10CustomersBySpending.png)

### 5. Customer Spending Segmentation

![Customer Spending Segmentation](Visualizations/CustomerSpendingSegmentation.png)

### 6. Inventory Stock Status

![Inventory Stock Status](Visualizations/InventoryStockStatus.png)

## Tools & Technologies

- **PostgreSQL** — Database querying and analysis.
- **DBeaver** — Database management and SQL execution.
- **Microsoft Excel** — Data visualization and reporting.
- **Visual Studio Code** — Project documentation and development.

## Limitations & Data Privacy

- Sales records are limited to 2004, restricting conclusions about current business performance.
- The `reorder` table contains no records, preventing reorder-frequency analysis.
- Product cost data is unavailable, so the analysis focuses on revenue rather than profitability.
- The dataset lacks website activity, marketing-funnel data, and validated customer churn labels.
- Sensitive customer information is excluded from public project materials.

## Project Goal

To develop practical SQL and business analysis skills through hands-on experience with real-world business scenarios, building a strong technical foundation for my future in **AI Engineering**.