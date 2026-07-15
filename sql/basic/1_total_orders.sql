-- BASIC TASK 1: Retrieve the total number of orders placed.
-- Description: Find the total number of orders placed over the year.
select count(order_id) as total_orders
from orders;
