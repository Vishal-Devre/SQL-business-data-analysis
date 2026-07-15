# Pizza Hut Sales Dataset Details

This directory contains the 4 CSV files representing Pizza Hut's sales transactions for a complete calendar year.

---

## Dataset Catalog

### 1. `pizza_types.csv`
Contains descriptive lookup data for the different pizza offerings.
*   **`pizza_type_id`** (VARCHAR, Primary Key): Unique code identifying the type of pizza (e.g., `classic_dlx`).
*   **`name`** (VARCHAR): The customer-friendly name of the pizza (e.g., `The Classic Deluxe Pizza`).
*   **`category`** (VARCHAR): Category classification (e.g., `Classic`, `Veggie`, `Supreme`, `Chicken`).
*   **`ingredients`** (VARCHAR): A comma-separated list of ingredients.

### 2. `pizzas.csv`
Contains product-level details mapping specific sizes and prices to each pizza type.
*   **`pizza_id`** (VARCHAR, Primary Key): Unique code representing a specific pizza size variation (e.g., `classic_dlx_m`).
*   **`pizza_type_id`** (VARCHAR, Foreign Key -> `pizza_types`): Connects this variation to its metadata details.
*   **`size`** (VARCHAR): The size option (`S`, `M`, `L`, `XL`, `XXL`).
*   **`price`** (DECIMAL): The retail price of the pizza in USD.

### 3. `orders.csv`
Contains high-level records of each customer transaction.
*   **`order_id`** (INT, Primary Key): Unique, sequential ID of the order.
*   **`date`** (DATE): The date the order was placed (YYYY-MM-DD format).
*   **`time`** (TIME): The timestamp when the order was placed (HH:MM:SS format).

### 4. `order_details.csv`
Contains individual line items for each order, showing which pizzas were purchased and in what quantities.
*   **`order_details_id`** (INT, Primary Key): Unique row identifier for each line item.
*   **`order_id`** (INT, Foreign Key -> `orders`): Connects the line item to its parent order.
*   **`pizza_id`** (VARCHAR, Foreign Key -> `pizzas`): Identifies which specific pizza size variation was purchased.
*   **`quantity`** (INT): The quantity of this pizza ordered.

---

## Data Relationships

```
┌──────────────────┐               ┌─────────────────┐
│     orders       │               │  order_details  │
├──────────────────┤               ├─────────────────┤
│ order_id   (PK) ─┼──────────────○│ order_details_id│
│ date             │               │ order_id   (FK) │
│ time             │               │ pizza_id   (FK) ┼─────┐
└──────────────────┘               │ quantity        │     │
                                   └─────────────────┘     │
                                                           │
┌──────────────────┐               ┌─────────────────┐     │
│   pizza_types    │               │     pizzas      │     │
├──────────────────┤               ├─────────────────┤     │
│ pizza_type_id(PK)┼──────────────○│ pizza_id   (PK) ◄─────┘
│ name             │               │ pizza_type_id(FK)
│ category         │               │ size            │
│ ingredients      │               │ price           │
└──────────────────┘               └─────────────────┘
```
