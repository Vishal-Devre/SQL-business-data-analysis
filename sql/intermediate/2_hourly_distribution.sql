-- =========================================================================
-- INTERMEDIATE TASK 2: Determine the distribution of orders by hour of the day.
-- Description: Group orders by the hour they were placed and count the orders.
-- Tables involved: orders
-- Expected Output: Hour-wise count of orders (e.g. Hour 11, 12, 13...)
-- =========================================================================

-- Write your SQL query below:
-- Hint: Use HOUR(order_time) function to extract the hour from `time` column.
-- GROUP BY HOUR(order_time) and COUNT(order_id).

