# SQL Product Sales Analysis (Pizza Hut)

Welcome to the **SQL Product Sales Analysis** project! This project focuses on analyzing sales and transactional data for a fictitious Pizza Hut store over a year. The analysis spans three complexity levels: **Basic**, **Intermediate**, and **Advanced** queries.

This repository is structured as an interactive learning project. The SQL query files are provided as templates with detailed comments and descriptions, allowing you to write and run the SQL code yourself.

---

## Project Structure

```
SQL-Product-Sales-Analysis/
├── README.md                          # Main project overview and instructions
├── LICENSE                            # MIT License file
├── .gitignore                         # Git ignore file for temp files, OS files
│
├── dataset/
│   ├── orders.csv                     # High-level order data (ID, date, time)
│   ├── order_details.csv              # Transaction line items (details ID, order ID, pizza ID, quantity)
│   ├── pizzas.csv                     # Pizza variations (ID, type, size, price)
│   ├── pizza_types.csv                # Catalog of pizza names, categories, ingredients
│   └── README.md                      # Dataset details and data dictionary
│
├── database/
│   ├── create_database.sql            # Guide & script to initialize the pizza_hut database
│   └── schema.sql                     # Guide & schema queries to create tables
│
├── sql/
│   ├── pizza_sales_analysis.sql       # Consolidated template for all analysis queries
│   ├── business_questions.sql         # Consolidated business questions template
│   │
│   ├── basic/                         # Basic query templates
│   │   ├── 1_total_orders.sql
│   │   ├── 2_total_revenue.sql
│   │   ├── 3_highest_priced_pizza.sql
│   │   ├── 4_common_pizza_size.sql
│   │   └── 5_top_5_pizza_types.sql
│   │
│   ├── intermediate/                  # Intermediate query templates
│   │   ├── 1_total_quantity_ordered.sql
│   │   ├── 2_hourly_distribution.sql
│   │   ├── 3_category_distribution.sql
│   │   ├── 4_avg_pizzas_per_day.sql
│   │   └── 5_top_3_pizzas_by_revenue.sql
│   │
│   └── advanced/                      # Advanced query templates
│       ├── 1_revenue_percentage_contribution.sql
│       ├── 2_cumulative_revenue.sql
│       └── 3_top_3_pizzas_per_category.sql
│
├── insights/
│   └── key_insights.md                # Analytical business findings summary
│
└── screenshots/
    ├── database_schema.png            # Visual database schema diagram
    ├── query_results.png              # Query results representation screenshot
    └── execution.png                  # MySQL Workbench execution representation
```

---

## Schema Overview

The database `pizza_hut` consists of 4 main tables:
1.  **`orders`**: Holds high-level data of order occurrences.
2.  **`order_details`**: Holds line-item quantities ordered for each pizza within an order.
3.  **`pizzas`**: Maps each pizza variation (e.g., size, price) to its unique ID.
4.  **`pizza_types`**: Stores the descriptive name, category, and ingredient list for each pizza type.

```mermaid
erDiagram
    orders ||--o{ order_details : "contains"
    pizzas ||--o{ order_details : "ordered_in"
    pizza_types ||--o{ pizzas : "describes"

    orders {
        int order_id PK
        date order_date
        time order_time
    }

    order_details {
        int order_details_id PK
        int order_id FK
        varchar pizza_id FK
        int quantity
    }

    pizzas {
        varchar pizza_id PK
        varchar pizza_type_id FK
        varchar size
        decimal price
    }

    pizza_types {
        varchar pizza_type_id PK
        varchar name
        varchar category
        varchar ingredients
    }
```

---

## How to Proceed with the Project

### Step 1: Database Setup
1. Open MySQL Workbench.
2. Create a new database `pizza_hut` using the guidelines in `database/create_database.sql`.
3. Create the required tables (`pizzas`, `pizza_types`, `orders`, and `order_details`) by following instructions in `database/schema.sql`.

### Step 2: Data Import
*   For small files (`pizzas.csv` and `pizza_types.csv`), import data using the **Table Data Import Wizard** in MySQL Workbench.
*   For large files (`orders.csv` and `order_details.csv`), use the optimized manual creation commands in `database/schema.sql` and run local data loading commands (or the wizard) to import the CSV data.

### Step 3: Solve the SQL Tasks
Navigate to the `sql/` directory and open each file to write your SQL queries.
*   **Basic**: Standard aggregations (counts, sums, max, group-by).
*   **Intermediate**: Multi-table JOINs, subqueries, and date/time formatting functions.
*   **Advanced**: Window functions (`RANK()`, `DENSE_RANK()`), CTEs, cumulative aggregations, and percentage calculation formulas.

---

## SQL Analysis Problem Statements

### Basic Queries
1. **Total Orders**: Retrieve the total number of orders placed.
2. **Total Revenue**: Calculate the total revenue generated from pizza sales.
3. **Highest-Priced Pizza**: Identify the highest-priced pizza.
4. **Common Size**: Identify the most common pizza size ordered.
5. **Top 5 Pizza Types**: List the top 5 most ordered pizza types along with their quantities.

### Intermediate Queries
1. **Total Quantity by Category**: Join the necessary tables to find the total quantity of each pizza category ordered.
2. **Hourly Distribution**: Determine the distribution of orders by hour of the day.
3. **Category-wise Distribution**: Join relevant tables to find the category-wise distribution of pizzas.
4. **Daily Average Pizzas**: Group the orders by date and calculate the average number of pizzas ordered per day.
5. **Top 3 Pizzas by Revenue**: Determine the top 3 most ordered pizza types based on revenue.

### Advanced Queries
1. **Category Percentage Contribution**: Calculate the percentage contribution of each pizza category to total revenue.
2. **Cumulative Revenue**: Analyze the cumulative revenue generated over time.
3. **Top 3 Pizzas per Category**: Determine the top 3 most ordered pizza types based on revenue for each pizza category.

---

## Key Business Insights

Once you finish writing and executing the queries, compare your findings with the documented answers in `insights/key_insights.md`. These insights help explain real-world business decisions (such as peak staffing hours, ingredient inventory planning, and menu optimization).
