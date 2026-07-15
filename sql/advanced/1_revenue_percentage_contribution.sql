-- =========================================================================
-- ADVANCED TASK 1: Calculate percentage contribution of each pizza category to total revenue.
-- Description: Group by category, calculate sum of revenue, and divide by the total overall revenue.
-- Tables involved: pizza_types, pizzas, order_details
-- Expected Output: Classic (26.91%), Supreme (25.46%), Chicken (23.96%), Veggie (23.68%)
-- =========================================================================

-- Write your SQL query below:
-- Hint: Multiply the category revenue by 100 and divide by a subquery 
-- that calculates the total overall revenue.
-- Total overall revenue query: (SELECT SUM(quantity * price) FROM order_details JOIN pizzas ON order_details.pizza_id = pizzas.pizza_id)

