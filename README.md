# E-Commerce Sales & Customer Intelligence

## 1. Project Overview

E-Commerce Sales & Customer Intelligence is a data analytics project built using the Olist Brazilian E-Commerce Public Dataset.

The project aims to analyze e-commerce transactions, customer behavior, product performance, payment preferences, and delivery operations to identify meaningful business insights.

## 2. Business Objectives

- Analyze overall sales performance and order trends.
- Identify top-performing product categories.
- Understand customer purchasing behavior.
- Analyze payment methods and preferences.
- Evaluate order delivery performance.
- Examine customer reviews and satisfaction.
- Identify patterns that can support business decisions.

## 3. Dataset

**Source:** Olist Brazilian E-Commerce Public Dataset (Kaggle)

The dataset contains approximately 100,000 orders from 2016–2018.

It consists of nine CSV files:

| Dataset              | Description                          |
| -------------------- | ------------------------------------ |
| Customers            | Customer information and locations   |
| Orders               | Order status and timestamps          |
| Order Items          | Products purchased in each order     |
| Order Payments       | Payment methods and values           |
| Order Reviews        | Customer ratings and feedback        |
| Products             | Product information                  |
| Sellers              | Seller information                   |
| Geolocation          | Geographic coordinates               |
| Category Translation | Portuguese-to-English category names |

## 4. Technology Stack

- **Database:** MySQL
- **Programming:** Python
- **Data Manipulation:** Pandas, NumPy
- **Database Connectivity:** SQLAlchemy, PyMySQL
- **Data Visualization:** Matplotlib, Seaborn
- **Development Environment:** Jupyter Notebook, VS Code
- **Version Control:** Git

## 5. Project Structure

```text
ecommerce-sales-analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
├── scripts/
├── sql/
├── reports/
├── powerbi/
│   └── screenshots/
│
├── .env.example
├── .gitignore
├── README.md
└── requirements.txt
```

## 6. Database Design

The project uses MySQL as its primary database.

Nine raw staging tables have been created:

1. customers
2. geolocation
3. order_items
4. order_payments
5. order_reviews
6. orders
7. products
8. sellers
9. category_translation

## 7. Data Quality Validation

Initial validation was performed using SQL.

Checks included:

- Missing values in selected customer and order fields.
- Duplicate customer, order, and product IDs.
- Referential integrity between orders and customers.
- Referential integrity between order items, orders, and products.
- Order status distribution.
- Dataset date range.
- Payment method distribution.

### Initial Findings

- No missing values in the selected customer and order fields.
- No duplicate IDs in the tested tables.
- No unmatched records in the tested relationships.
- Dataset order dates range from September 2016 to October 2018.
- Credit card is the most frequently recorded payment method.

## 8. Business Questions

The analysis will investigate:

1. How are sales and order volumes changing over time?
2. Which product categories generate the highest sales?
3. Which locations contribute the most orders?
4. What percentage of customers make repeat purchases?
5. Which payment methods are most popular?
6. How efficiently are orders delivered?
7. How do customer reviews relate to delivery performance?

## 9. Project Status

- [x] Project structure created.
- [x] Python environment configured.
- [x] Dataset downloaded and extracted.
- [x] MySQL database configured.
- [x] Environment variables configured.
- [x] CSV datasets imported into MySQL.
- [x] Initial data quality validation completed.
- [ ] SQL business analysis.
- [ ] Python exploratory data analysis.
- [ ] Data visualization and dashboard.
- [ ] Final business insights and recommendations.

## 10. Disclaimer

This project uses historical public e-commerce data provided by Olist. The analysis represents historical marketplace activity and should not be interpreted as current market performance.
