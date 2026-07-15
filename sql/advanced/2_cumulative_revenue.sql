-- =========================================================================
-- ADVANCED TASK 2: Analyze the cumulative revenue generated over time.
-- Description: Calculate the total revenue for each date, then use a running sum (Window Function) to cumulate over time.
-- Tables involved: orders, order_details, pizzas
-- Expected Output: Date-wise revenue along with a growing cumulative total column
-- =========================================================================

-- Write your SQL query below:
-- Hint: First create a subquery or CTE that groups orders and order_details by date 
-- and sums the daily revenue. Then, use SUM(daily_revenue) OVER (ORDER BY order_date) 
-- to calculate cumulative revenue.

