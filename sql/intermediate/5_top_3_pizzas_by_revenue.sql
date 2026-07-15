-- =========================================================================
-- INTERMEDIATE TASK 5: Determine the top 3 most ordered pizza types based on revenue.
-- Description: Group by pizza type name, sum the product of (quantity * price), and get the top 3.
-- Tables involved: pizza_types, pizzas, order_details
-- Expected Output: Thai Chicken Pizza, Barbecue Chicken Pizza, California Chicken Pizza
-- =========================================================================

-- Write your SQL query below:
-- Hint: JOIN pizza_types, pizzas, and order_details. GROUP BY pizza_types.name,
-- SUM(order_details.quantity * pizzas.price) as revenue, ORDER BY revenue DESC, LIMIT 3.

