# E-Commerce Sales & Customer Analytics | Power BI & SQL

![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Database%20Analytics-blue)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-Data%20Analysis-orange)
![Power Query](https://img.shields.io/badge/Power%20Query-ETL-green)

## 📌 Project Overview

An end-to-end e-commerce business intelligence case study
using Power BI, SQL, DAX, and Power Query to analyze sales
performance, customer purchasing behavior, product demand,
regional revenue, delivery efficiency, and customer retention.

The project explores Amazon-style e-commerce business
challenges and translates historical data into actionable
business insights and strategic recommendations.

## 🎯 Business Objectives

- Analyze revenue growth and historical sales trends.
- Identify high-value customers and purchasing patterns.
- Evaluate product and category performance.
- Analyze geographical revenue distribution.
- Identify seasonal sales and promotional opportunities.
- Evaluate product returns and customer satisfaction.
- Analyze delivery efficiency and logistics performance.
- Develop customer loyalty and retention strategies.
- Build an interactive Power BI dashboard.

## 📊 Key Performance Indicators

| Metric | Reported Value |
|---|---:|
| Total Revenue | 107.24M |
| Order ID Count | Approximately 113K |
| Total Order Quantity | 602.81K |
| Average Sale Price | 949.02 |
| Unique Products | 44 |
| Product Categories | 5 |
| Return Percentage | 27.01% |
| Average Customer Rating | 2.73/5 |
| Average Delivered Order Wait Time | 9.41 Days |
| Analysis Period | 2015–2020 |
| Objective Questions | 20 |
| Subjective Questions | 16 |

## 🛠️ Tools & Technologies

- Microsoft Power BI Desktop
- SQL
- MySQL
- DAX (Data Analysis Expressions)
- Power Query
- M Language
- Relational Data Modeling
- Microsoft Word
- Microsoft PowerPoint

## 🗄️ Data Modeling & Transformation

- Customer and Orders tables
- One-to-many relationship using CustomerID
- Power Query data transformation
- Merging queries
- Null and blank value handling
- Duplicate record handling
- Data type validation
- Calculated columns
- DAX measures
- Interactive report visualizations

## 💻 DAX Concepts Demonstrated

- SUM()
- AVERAGE()
- COUNT()
- DISTINCTCOUNT()
- CALCULATE()
- FILTER()
- DATEDIFF()
- SAMEPERIODLASTYEAR()
- Time Intelligence
- Calculated Columns
- KPI Measures
- Previous-Year Sales Analysis

## 🧮 SQL Concepts Demonstrated

- Common Table Expressions (CTEs)
- Window Functions
- LAG() and LEAD()
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN and CROSS JOIN
- CASE WHEN Statements
- COALES()
- Date Formatting and Conversion
- Month-over-Month Revenue Growth
- Rolling Three-Month Revenue Averages
- Customer Value Scoring
- Year-over-Year Sales Comparison
- Data Manipulation using UPDATE

## 📈 Revenue Performance Analysis

- Revenue remained relatively stable between
  16M and 17M during 2015–2019.
- Revenue increased to approximately 24M in 2020.
- The presentation reports approximately 41%
  year-over-year revenue growth in 2020.
- January recorded the highest aggregated monthly
  revenue at approximately 10.1M.
- June and September showed comparatively lower
  sales, highlighting promotional opportunities.

## 🛍️ Product Category Performance

| Product Category | Approximate Revenue |
|---|---:|
| Phones & Tablets | 39M |
| Electronics | 33M |
| Fashion | 12M |
| Health & Beauty | 12M |
| Home & Office | 12M |

Phones, Tablets, and Electronics emerged as the
leading revenue-generating product categories.

## 🌍 Regional Sales Analysis

| Region | Approximate Revenue |
|---|---:|
| Greater Accra | 27M |
| Ashanti | 23M |
| Western | 17M |
| Weija | 13M |
| Upper West | 5M |

Zone 3 recorded the highest regional zone revenue
at approximately 46.17M.

These findings support regional marketing,
distribution planning, and resource allocation.

## 🚚 Delivery Performance Analysis

| Delivery Type | Average Waiting Time |
|---|---:|
| Express Delivery | 3.5 Days |
| Standard Delivery | 10 Days |
| Shipped from Abroad | 15 Days |

Express delivery recorded the shortest waiting time,
while internationally shipped products experienced
the longest delivery durations.

## 📦 Product Return Analysis

The dashboard reports a return percentage of 27.01%.

Major reported return reasons include:

- Defective products
- Missing items or parts
- Products not meeting customer expectations
- Incorrect items delivered
- Product description mismatch

These findings highlight opportunities to improve
quality control, packaging, product information,
and fulfillment accuracy.

## 👥 Customer Segmentation & Loyalty Strategy

A proposed customer loyalty framework was developed
to support personalized marketing and retention.

| Loyalty Tier | Target Segment |
|---|---|
| Platinum | High-value customers |
| Diamond | Frequent purchasers |
| Gold | Occasional purchasers |
| Silver | Newly acquired customers |
| Bronze | Low-conversion browsers |

Proposed benefits include personalized discounts,
cashback, exclusive offers, priority delivery,
and targeted promotional campaigns.

## 📊 Interactive Power BI Dashboard

The Power BI report covers:

- Revenue and sales KPIs
- Annual and monthly sales trends
- Product category performance
- Customer demographic analysis
- Geographical revenue distribution
- Delivery performance
- Order status and returns
- Customer ratings
- Product demand analysis

## 💡 Strategic Business Recommendations

1. Prioritize high-revenue product categories.
2. Develop targeted promotions during low-sales months.
3. Introduce personalized customer loyalty programs.
4. Improve product quality and description accuracy.
5. Reduce delivery delays through logistics optimization.
6. Strengthen packaging and order verification processes.
7. Expand marketing efforts in lower-performing regions.
8. Monitor customer satisfaction and return trends.
9. Test promotional strategies before scaling.
10. Use Power BI dashboards for continuous KPI monitoring.

## 📂 Project Deliverables

| Deliverable | File |
|---|---|
| Interactive Power BI Dashboard | [Power BI File](E-commerce_dashboard_piyush_kumar.pbix) |
| SQL Source Code | [SQL Queries](powerbi_piyush.sql) |
| Detailed Analytical Report | [Word Report](powerbi_report_piyush.docx) |
| Executive Presentation | [PowerPoint Presentation](E-COMMERCE_piyushkumar.pptx) |

## 🚀 How to Explore the Project

1. Download the PBIX file.
2. Open it using Microsoft Power BI Desktop.
3. Explore the dashboard and report visualizations.
4. Review the data model and DAX measures.
5. Review the SQL queries using MySQL Workbench.
6. Refer to the analytical report and presentation
   for detailed findings and recommendations.

## ⚠️ Data Limitations & Reproducibility

- This is an educational e-commerce business case study,
  not an official Amazon business report.
- Findings are specific to the supplied dataset.
- The original source dataset is not separately included.
- The original dashboard labels an OrderID count as
  Total Customers; distinct customer counts should be
  calculated separately.
- Revenue definitions differ across some SQL and DAX
  calculations and require reconciliation.
- The reported average order value uses an average
  sale price measure and requires order-level validation.
- The customer composite score combines metrics with
  different scales and would benefit from normalization.
- SQL UPDATE and RENAME statements should only be
  executed against an appropriate test database.
- Proposed business strategies require further
  validation before implementation.

## 🏆 Skills Demonstrated

- Power BI Dashboard Development
- Business Intelligence
- Advanced SQL
- DAX
- Power Query
- Data Transformation
- Relational Data Modeling
- Sales Analytics
- Customer Segmentation
- Retail & E-Commerce Analytics
- Revenue Trend Analysis
- Logistics Analytics
- KPI Reporting
- Data Visualization
- Business Storytelling
- Strategic Decision Making

## 👤 Author

**Piyush Kumar**

Data Science | Business Analytics | Power BI |
SQL | Python | Microsoft Excel | Business Intelligence

[GitHub Profile](https://github.com/Piyush07-prog)

