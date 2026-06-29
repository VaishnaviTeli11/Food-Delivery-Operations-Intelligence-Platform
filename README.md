<div align="center">

# Food Delivery Operations Intelligence Platform

### End-to-End Business Intelligence Solution using Python, MySQL & Power BI

A complete Business Intelligence project that simulates the operations of a modern food delivery platform (similar to Zomato, Swiggy, or Uber Eats), transforming raw transactional data into actionable business insights through SQL analytics and interactive Power BI dashboards.

![Python](https://img.shields.io/badge/Python-3.11-blue?logo=python)
![MySQL](https://img.shields.io/badge/MySQL-8.0-orange?logo=mysql)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi)
![SQL](https://img.shields.io/badge/SQL-Advanced-blue)
![License](https://img.shields.io/badge/License-MIT-green)

</div>

---

# Project Overview

Food delivery platforms generate millions of operational records every day. Extracting business value from this data is essential for improving customer satisfaction, restaurant performance, operational efficiency, and revenue.

This project recreates a realistic food delivery ecosystem by generating synthetic business data, storing it in a relational MySQL database, performing advanced SQL analytics, and visualizing key business metrics using Power BI.

The project demonstrates the complete data analytics workflow—from raw data generation to executive-level business reporting.

---

# Business Problem

Business stakeholders need answers to questions such as:

- Which restaurants generate the highest revenue?
- Which cuisines are most popular?
- Who are the highest-value customers?
- How efficient are deliveries?
- Which payment methods are most preferred?
- Which cities contribute the highest revenue?
- What are the peak ordering hours?
- What percentage of deliveries are delayed?

This dashboard provides answers to these questions through interactive business intelligence reports.

---

# Project Highlights

✔ Generated **100,000 realistic food delivery orders**

✔ Created **300,000+ order item records**

✔ Designed a **fully normalized relational database**

✔ Developed **Advanced SQL Analytics**

✔ Built **5 Interactive Power BI Dashboard Pages**

✔ Implemented **20+ Business KPIs**

✔ Performed **Customer, Restaurant, Delivery & Payment Analytics**

✔ End-to-End Analytics Workflow from Python → MySQL → Power BI

---

# Tech Stack

| Category | Technologies |
|-----------|-------------|
| Programming | Python |
| Libraries | Pandas, Faker |
| Database | MySQL |
| Query Language | SQL |
| Visualization | Power BI |
| Version Control | Git & GitHub |

---

# Project Architecture

```text
Python Scripts
        │
        ▼
Synthetic CSV Datasets
        │
        ▼
MySQL Relational Database
        │
        ▼
SQL Analysis & Business Queries
        │
        ▼
Power BI Data Model
        │
        ▼
Interactive Executive Dashboard
        │
        ▼
Business Insights
```

---

# Database Design

The project uses a normalized relational database consisting of:

| Table | Description |
|--------|-------------|
| Customers | Customer information |
| Restaurants | Restaurant details |
| Menu Items | Restaurant menu |
| Riders | Delivery partners |
| Orders | Order transactions |
| Order Items | Item-level order details |
| Payments | Payment records |
| Deliveries | Delivery tracking |
| Ratings | Customer ratings |
| Support Tickets | Customer complaints |

---

# Dataset Summary

| Dataset | Records |
|-----------|---------:|
| Customers | 50,000 |
| Restaurants | 1,000 |
| Riders | 5,000 |
| Menu Items | 11,767 |
| Orders | 100,000 |
| Order Items | ~300,000 |
| Payments | 100,000 |
| Deliveries | 100,000 |
| Ratings | 100,000 |
| Support Tickets | 10,000+ |

---

# SQL Analytics

The project includes extensive SQL analysis ranging from beginner to advanced concepts.

## Basic SQL

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- Aggregate Functions
- INNER JOIN
- LEFT JOIN

Business Questions Solved:

- Monthly Revenue
- Orders by Cuisine
- Revenue by City
- Customer Spending
- Restaurant Revenue
- Delivery Performance

---

## Advanced SQL

Implemented advanced database concepts including:

- Complex Joins
- Nested Subqueries
- Correlated Subqueries
- EXISTS / NOT EXISTS
- Common Table Expressions (CTEs)
- Window Functions
- Ranking Functions
- Views
- Stored Procedures
- Transactions
- Index Optimization

---

# Power BI Dashboard

The dashboard consists of **five interactive pages** designed for different business stakeholders.

---

# Executive Overview

Provides a high-level summary of business performance.

### KPIs

- Total Revenue
- Total Orders
- Total Customers
- Total Restaurants

### Visuals

- Revenue by Month
- Orders by Cuisine
- Revenue by City
- Customers by City

---

# Restaurant Analysis

Analyzes restaurant performance and operational efficiency.

### KPIs

- Total Restaurants
- Average Rating
- Average Order Value
- Average Delivery Time

### Visuals

- Revenue by Restaurant
- Orders by Restaurant
- Highest Rated Restaurants
- Restaurant Order Volume
- Average Delivery Time by Restaurant

---

# Customer Analysis

Provides customer behavior insights.

### KPIs

- Total Customers
- Repeat Customers

### Visuals

- Top Customers
- Spending Distribution
- Customer Segmentation
- Repeat Customer Analysis

---

# Delivery Analysis

Measures operational delivery efficiency.

### KPIs

- Average Delivery Time
- Maximum Delivery Time
- Minimum Delivery Time
- Most Used Vehicle Type

### Visuals

- Late vs On-Time Deliveries
- Delivery Time Distribution
- Delivery Time vs Revenue
- Peak Delivery Hours

---

# Payment Analysis

Provides payment performance insights.

### KPIs

- Successful Payments
- Pending Payments
- Refunded Payments
- Payment Success Rate

### Visuals

- Payment Method Distribution
- Revenue by Payment Method
- Payment Status Distribution
- Revenue by Payment Status

---

# 📸 Dashboard Preview

## Executive Dashboard

> *![alt text](<screenshots/Executive Page.png>)*

---

## Restaurant Analysis

> *![alt text](<screenshots/Restaurant Analysis.png>)*

---

## Customer Analysis

> *![alt text](<screenshots/Customer Analysis.png>)*

---

## Delivery Analysis

> *![alt text](<screenshots/Delivery Analysis.png>)*

---

## Payment Analysis

> *![alt text](<screenshots/Payment Analysis.png>)*

---

# Business Insights

The dashboard enables decision-makers to:

- Identify top-performing restaurants
- Monitor monthly revenue trends
- Analyze customer spending behavior
- Measure customer retention
- Evaluate delivery efficiency
- Identify delayed deliveries
- Compare payment method adoption
- Track restaurant ratings
- Analyze city-wise business performance
- Monitor operational KPIs in real time

---

# Repository Structure

```
Food-Delivery-Operations-Intelligence/

│
├── Data/
│   ├── customers.csv
│   ├── restaurants.csv
│   ├── menu_items.csv
│   ├── riders.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── payments.csv
│   ├── deliveries.csv
│   ├── ratings.csv
│   └── support_tickets.csv
│
├── Scripts/
│   ├── generate_customers.py
│   ├── generate_restaurants.py
│   ├── generate_menu.py
│   ├── generate_orders.py
│   ├── generate_order_items.py
│   ├── generate_payments.py
│   ├── generate_deliveries.py
│   ├── generate_ratings.py
│   └── generate_support_tickets.py
│
├── SQL/
│   ├── database_schema.sql
│   ├── analysis_queries.sql
│   └── advanced_queries.sql
│
├── Dashboard/
│   └── Food_Delivery_Intelligence.pbix
│
└── README.md
```

---

# Skills Demonstrated

- Python Programming
- Data Generation
- Data Cleaning
- Relational Database Design
- MySQL
- SQL
- Advanced SQL
- Data Modeling
- Power BI
- DAX
- KPI Development
- Dashboard Design
- Data Visualization
- Business Intelligence
- Analytical Thinking
- ETL Workflow

---

# Future Improvements

Potential enhancements for future versions:

- Deploy dashboards to Power BI Service
- Integrate a live SQL database
- Build customer churn prediction models
- Forecast future sales using time-series models
- Develop restaurant recommendation systems
- Create real-time delivery monitoring dashboards
- Implement Row-Level Security (RLS)

---

# 👩‍💻 About the Author

**Vaishnavi Teli**

Statistics Graduate | Aspiring Data Analyst

📧 Email: *vaishnaviteli11.com*

💼 LinkedIn: *www.linkedin.com/in/vaishnavi-teli*

🐙 GitHub: *VaishnaviTeli11*

---

<div align="center">

### ⭐ If you found this project interesting, consider giving it a star!

</div>