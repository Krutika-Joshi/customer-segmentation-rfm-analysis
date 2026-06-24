# Customer Segmentation using RFM Analysis

## Project Overview

This project performs Customer Segmentation using RFM (Recency, Frequency, Monetary) Analysis on an Online Retail dataset using SQL and Power BI.

Customers were segmented into:

- Champion
- Loyal Customer
- Potential Loyalist
- At Risk
- Lost Customer

---

## Dashboard Preview

![Dashboard](dashboard.png)

---
## Tools Used

- Oracle SQL Developer
- SQL
- Power BI
- GitHub

---

## Dataset

Online Retail Dataset

---

## Project Workflow

### 1. Data Cleaning

- Removed NULL Customer IDs
- Removed negative quantities
- Removed zero and negative prices

### 2. RFM Analysis

Calculated:

- Recency
- Frequency
- Monetary

### 3. Customer Scoring

Used SQL Window Functions:

- R Score
- F Score
- M Score

using `NTILE(5)`.

### 4. Customer Segmentation

Segmented customers into:

- Champion
- Loyal Customer
- Potential Loyalist
- At Risk
- Lost Customer

using SQL CASE statements.

### 5. Power BI Dashboard

Dashboard includes:

- Total Customers
- Total Revenue
- Average Customer Value
- Customer Segment Distribution
- Revenue by Customer Segment
- Top Customers by Revenue

---

## Key Insights

- Champion customers generated the highest revenue.
- Lost Customers formed the largest customer segment.
- RFM analysis helped identify customer retention opportunities.
- Customer segmentation supports targeted marketing strategies.

---

## Author

Krutika Joshi  
BE Computer Engineering  
Mumbai University
