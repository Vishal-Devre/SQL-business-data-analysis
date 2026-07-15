-- =========================================================================
-- TABLE CREATION & SCHEMA DESIGN TEMPLATE
-- Project: SQL Pizza Hut Sales Analysis
-- Description: Instructions to create the 4 tables with correct types and keys.
-- =========================================================================

-- =========================================================================
-- TABLE 1: pizza_types
-- Columns:
--   - pizza_type_id: VARCHAR(50), Primary Key
--   - name: VARCHAR(100), Not Null
--   - category: VARCHAR(50), Not Null
--   - ingredients: VARCHAR(255)
-- =========================================================================

-- Write your CREATE TABLE query for `pizza_types` here:


-- =========================================================================
-- TABLE 2: pizzas
-- Columns:
--   - pizza_id: VARCHAR(50), Primary Key
--   - pizza_type_id: VARCHAR(50), Foreign Key referencing pizza_types(pizza_type_id)
--   - size: VARCHAR(10), Not Null
--   - price: DECIMAL(10, 2), Not Null
-- =========================================================================

-- Write your CREATE TABLE query for `pizzas` here:


-- =========================================================================
-- TABLE 3: orders
-- Columns:
--   - order_id: INT, Primary Key
--   - date: DATE, Not Null
--   - time: TIME, Not Null
-- =========================================================================

-- Write your CREATE TABLE query for `orders` here:


-- =========================================================================
-- TABLE 4: order_details
-- Columns:
--   - order_details_id: INT, Primary Key
--   - order_id: INT, Foreign Key referencing orders(order_id)
--   - pizza_id: VARCHAR(50), Foreign Key referencing pizzas(pizza_id)
--   - quantity: INT, Not Null
-- =========================================================================

-- Write your CREATE TABLE query for `order_details` here:


-- =========================================================================
-- DATA IMPORT INSTRUCTIONS:
-- 
-- 1. Use the Table Data Import Wizard in MySQL Workbench for smaller files:
--    - Right-click on `pizza_types` table -> Table Data Import Wizard -> select `pizza_types.csv`
--    - Right-click on `pizzas` table -> Table Data Import Wizard -> select `pizzas.csv`
-- 
-- 2. For larger files (`orders` and `order_details`), if the wizard is slow, 
--    you can enable local infiles and load the data manually:
--    
--    SET GLOBAL local_infile = 1;
--    
--    LOAD DATA LOCAL INFILE 'C:/path/to/orders.csv'
--    INTO TABLE orders
--    FIELDS TERMINATED BY ',' 
--    ENCLOSED BY '"'
--    LINES TERMINATED BY '\r\n'
--    IGNORE 1 ROWS;
--
--    LOAD DATA LOCAL INFILE 'C:/path/to/order_details.csv'
--    INTO TABLE order_details
--    FIELDS TERMINATED BY ',' 
--    ENCLOSED BY '"'
--    LINES TERMINATED BY '\r\n'
--    IGNORE 1 ROWS;
-- =========================================================================
