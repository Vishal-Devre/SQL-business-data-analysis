# Pizza Hut Sales Analysis - Key Business Insights

This document summarizes the expected findings and business insights derived from the database after running the queries in the `sql/` folder. Use this as a reference guide to verify your SQL outputs.

---

## 1. Key Performance Indicators (KPIs)

*   **Total Orders Placed**: **21,350 orders**
    *   *Business Impact*: Reflects the overall customer traffic and transaction volume over the 1-year period.
*   **Total Revenue**: **$817,860.05**
    *   *Business Impact*: Represents gross sales before accounting for raw ingredient costs, labor, and overhead.
*   **Highest-Priced Pizza**: **The Greek Pizza (Size: XXL) at $35.95**
    *   *Business Impact*: A high-ticket item, but ordered infrequently due to its size and price.

---

## 2. Product and Inventory Insights

*   **Most Common Pizza Size Ordered**: **L (Large)**
    *   *Business Impact*: Large pizzas are the preferred choice for customers, followed by Medium (M) and Small (S). This helps in sizing pizza boxes and purchasing appropriate dough portions.
*   **Top 5 Pizza Types by Quantity**:
    1.  **The Classic Deluxe Pizza** (2,453 units)
    2.  **The Barbecue Chicken Pizza** (2,432 units)
    3.  **The Hawaiian Pizza** (2,422 units)
    4.  **The Pepperoni Pizza** (2,418 units)
    5.  **The Thai Chicken Pizza** (2,371 units)
    *   *Business Impact*: These 5 pizzas make up a significant portion of orders. Staff should ensure that ingredients for these types (chicken, pepperoni, pineapple, etc.) are always in stock.
*   **Category-wise Sales Volume**:
    *   **Classic**: ~14,888 pizzas ordered
    *   **Supreme**: ~11,987 pizzas ordered
    *   **Veggie**: ~11,649 pizzas ordered
    *   **Chicken**: ~11,050 pizzas ordered

---

## 3. Operational and Temporal Insights

*   **Peak Business Hours**:
    *   **12:00 PM – 1:00 PM** (Lunch Rush): Significant spike in orders.
    *   **5:00 PM – 6:00 PM** (Dinner Rush): The highest peak of the day.
    *   *Business Impact*: Schedule more kitchen staff and delivery drivers during these two windows to minimize wait times.
*   **Average Pizzas Ordered per Day**: **~138 pizzas**
    *   *Business Impact*: Helps the manager set daily prep targets for dough and fresh toppings.
*   **Top 3 Pizzas by Revenue**:
    1.  **The Thai Chicken Pizza** (~$43,434)
    2.  **The Barbecue Chicken Pizza** (~$42,768)
    3.  **The California Chicken Pizza** (~$41,409)
    *   *Business Impact*: Chicken pizzas generate the highest individual revenue, making them excellent candidates for promotional bundles.

---

## 4. Advanced Strategic Insights

*   **Category Percentage Contribution to Revenue**:
    *   **Classic**: **26.91%**
    *   **Supreme**: **25.46%**
    *   **Chicken**: **23.96%**
    *   **Veggie**: **23.68%**
    *   *Business Impact*: Revenue is extremely balanced across all four categories. Marketing campaigns can safely focus on any category without risking a major drop in interest.
*   **Cumulative Revenue Over Time**:
    *   The revenue exhibits a steady, linear growth curve across the 358 days, indicating highly stable, non-seasonal demand.
*   **Top 3 Pizza Types per Category (Ranked by Revenue)**:
    *   **Classic**: 1. The Classic Deluxe, 2. The Spicy Italian, 3. The Italian Pepperoni
    *   **Chicken**: 1. The Thai Chicken, 2. The Barbecue Chicken, 3. The California Chicken
    *   **Supreme**: 1. The Sicilian, 2. The Italian Supreme, 3. The Southwest Chicken (or spicy supreme)
    *   **Veggie**: 1. The Four Cheese, 2. The Five Cheese, 3. The Mexicana
