-- =========================================================================
-- ADVANCED TASK 3: Determine the top 3 most ordered pizza types based on revenue for each pizza category.
-- Description: Group by category and name to sum revenue, and rank them partition-wise.
-- Tables involved: pizza_types, pizzas, order_details
-- Expected Output: Top 3 ranked pizzas inside Classic, Veggie, Supreme, Chicken
-- =========================================================================

-- Write your SQL query below:
-- Hint: Use a CTE to calculate category, name, and total revenue.
-- Inside the CTE (or a subquery), use RANK() OVER (PARTITION BY category ORDER BY revenue DESC) as rnk.
-- Finally, query the CTE/subquery to filter WHERE rnk <= 3.

