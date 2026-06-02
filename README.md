# 🛒 E-Commerce SQL Portfolio

**Author:** Juan David Antolinez  
**LinkedIn:** [juandantolinez](https://www.linkedin.com/in/juandantolinez/)  
**GitHub:** [juand009](https://github.com/juand009)

---

## 📌 About This Project

This project demonstrates core SQL skills using a simulated e-commerce database.  
It covers everything from basic queries to advanced window functions — all applied to real business questions.

---

## 🗄️ Database Overview

A relational database with 6 tables simulating an online store:

| Table | Description |
|---|---|
| `categories` | Product categories (Electronics, Clothing, Books, Home & Garden) |
| `products` | Products with prices and stock levels |
| `customers` | Customers from Colombia, USA, UK, Mexico, Argentina |
| `orders` | Purchase orders with status tracking |
| `order_items` | Line items within each order |
| `payments` | Payment records per order |

### Entity Relationship Diagram

```
categories (1) ──── (N) products (1) ──── (N) order_items
                                                    │
customers (1) ──── (N) orders (1) ──────────────────┘
                              │
                         (1) payments
```

---

## 📁 Repository Structure

```
sql-portfolio/
├── data/
│   └── setup.sql               # Creates tables and inserts sample data
├── queries/
│   ├── 01_basic_select.sql     # SELECT, WHERE, ORDER BY
│   ├── 02_joins.sql            # INNER JOIN, LEFT JOIN
│   ├── 03_aggregations.sql     # GROUP BY, COUNT, SUM, AVG, HAVING
│   ├── 04_subqueries_cte.sql   # Subqueries and CTEs
│   └── 05_window_functions.sql # RANK(), PARTITION BY, cumulative SUM
└── README.md
```

---

## 🧠 Business Questions Answered

### 01 — Basic SELECT
- Which products are running low on stock?
- Who are our customers in Colombia?
- Which orders were delivered in 2024?

### 02 — JOINs
- What did each customer buy exactly?
- Which customers have never placed an order?

### 03 — Aggregations
- Which product category generates the most revenue?
- Who are the top 5 customers by total spending?
- Which payment method has the highest average order value?

### 04 — Subqueries & CTEs
- Which products are priced above average?
- What is the monthly revenue breakdown?
- Who are our repeat customers?

### 05 — Window Functions
- What is the sales ranking of each product?
- How does each product's price compare to its category average?
- What is the cumulative revenue growth over time?

---

## 🚀 How to Run

### Option 1 — SQLite (local)
1. Download [DBeaver](https://dbeaver.io/download/) (free)
2. Create a new SQLite connection
3. Run `data/setup.sql` to create and populate the database
4. Run any query file from the `queries/` folder

### Option 2 — Online (no install needed)
1. Go to [db-fiddle.com](https://www.db-fiddle.com)
2. Select **SQLite** as the database engine
3. Paste `setup.sql` on the left panel
4. Paste any query on the right panel and click **Run**

---

## 🛠️ Skills Demonstrated

| Skill | File |
|---|---|
| `SELECT`, `WHERE`, `ORDER BY`, `LIMIT` | 01 |
| `INNER JOIN`, `LEFT JOIN`, multi-table joins | 02 |
| `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG` | 03 |
| Subqueries, CTEs (`WITH`) | 04 |
| `RANK()`, `DENSE_RANK()`, `PARTITION BY`, `SUM() OVER()` | 05 |

---

## 👤 About Me

Petroleum Engineer with a focus on data analytics in the Oil & Gas sector.  
Experienced in data analysis, ETL processes, and business intelligence tools including Power BI, Python, SQL, and Spotfire.  
Trilingual: Spanish, English, and French.

---

*Compatible with SQLite 3.x and PostgreSQL 13+*
