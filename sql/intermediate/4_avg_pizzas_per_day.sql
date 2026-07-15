-- =========================================================================
-- INTERMEDIATE TASK 4: Group the orders by date and calculate the average number of pizzas ordered per day.
-- Description: Group order_details by order_date, SUM the quantities, and then average them using a subquery.
-- Tables involved: orders, order_details
-- Expected Output: Average of ~138 pizzas/day
-- =========================================================================

-- Write your SQL query below:
-- Hint: Create a subquery that joins orders and order_details, groups by order_date, 
-- and sums the quantity. Then, run a SELECT AVG(total_quantity) on that subquery.

