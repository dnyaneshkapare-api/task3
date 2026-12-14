
-- =====================================================
-- TASK 3: SQL FOR DATA ANALYSIS
-- PROJECT: E-COMMERCE SQL DATABASE
-- =====================================================


-- 1. CREATE DATABASE
DROP DATABASE IF EXISTS Ecommerce_SQL_Database;

CREATE DATABASE Ecommerce_SQL_Database;

USE Ecommerce_SQL_Database;


-- 2. CREATE CUSTOMERS TABLE
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);


-- 3. CREATE PRODUCTS TABLE
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);


-- 4. CREATE ORDERS TABLE
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);


-- 5. CREATE ORDER_ITEMS TABLE
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);


-- 6. INSERT CUSTOMER DATA
INSERT INTO Customers VALUES
(1, 'Rahul', 'rahul@gmail.com', 'Pune'),
(2, 'Amit', 'amit@gmail.com', 'Mumbai'),
(3, 'Priya', 'priya@gmail.com', 'Pune'),
(4, 'Sneha', 'sneha@gmail.com', 'Delhi'),
(5, 'Karan', 'karan@gmail.com', 'Mumbai');


-- 7. INSERT PRODUCT DATA
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mouse', 'Electronics', 800),
(103, 'Chair', 'Furniture', 5000),
(104, 'Desk', 'Furniture', 10000),
(105, 'Headphones', 'Electronics', 2000);


-- 8. INSERT ORDER DATA
INSERT INTO Orders VALUES
(201, 1, '2026-01-10', 'Completed'),
(202, 2, '2026-01-12', 'Completed'),
(203, 3, '2026-01-15', 'Pending'),
(204, 1, '2026-01-20', 'Completed'),
(205, 4, '2026-01-25', 'Completed');


-- 9. INSERT ORDER ITEMS DATA
INSERT INTO Order_Items VALUES
(1, 201, 101, 1, 50000),
(2, 201, 102, 2, 800),
(3, 202, 103, 1, 5000),
(4, 203, 104, 1, 10000),
(5, 204, 105, 2, 2000),
(6, 205, 101, 1, 50000);


-- =====================================================
-- 10. BASIC SQL QUERIES
-- =====================================================

-- SELECT
SELECT * FROM Customers;

SELECT * FROM Products;

SELECT * FROM Orders;

SELECT * FROM Order_Items;


-- WHERE
SELECT * FROM Customers
WHERE city = 'Pune';


-- ORDER BY
SELECT * FROM Products
ORDER BY price DESC;


-- GROUP BY
SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;


-- =====================================================
-- 11. AGGREGATE FUNCTIONS
-- =====================================================

-- SUM: TOTAL REVENUE
SELECT
SUM(quantity * unit_price) AS Total_Revenue
FROM Order_Items;


-- AVG: AVERAGE PRODUCT PRICE
SELECT
AVG(price) AS Average_Product_Price
FROM Products;


-- COUNT: TOTAL CUSTOMERS
SELECT
COUNT(*) AS Total_Customers
FROM Customers;


-- MIN AND MAX PRODUCT PRICE
SELECT
MIN(price) AS Lowest_Price,
MAX(price) AS Highest_Price
FROM Products;


-- REVENUE BY PRODUCT
SELECT
p.product_name,
SUM(oi.quantity * oi.unit_price) AS Revenue
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY Revenue DESC;


-- =====================================================
-- 12. JOIN OPERATIONS
-- =====================================================

-- INNER JOIN
SELECT
c.customer_name,
o.order_id,
o.order_date
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;


-- LEFT JOIN
SELECT
c.customer_name,
o.order_id
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;


-- RIGHT JOIN
SELECT
c.customer_name,
o.order_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;


-- MULTIPLE TABLE JOIN
SELECT
c.customer_name,
o.order_id,
p.product_name,
oi.quantity,
oi.unit_price,
(oi.quantity * oi.unit_price) AS Total_Amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
ON o.order_id = oi.order_id
INNER JOIN Products p
ON oi.product_id = p.product_id;


-- =====================================================
-- 13. SUBQUERIES
-- =====================================================

-- PRODUCTS ABOVE AVERAGE PRICE
SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);


-- CUSTOMERS WHO HAVE PLACED ORDERS
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
);


-- PRODUCTS WITH PRICE ABOVE 5000
SELECT product_name, price
FROM Products
WHERE price > 5000;


-- =====================================================
-- 14. CREATE VIEWS
-- =====================================================

CREATE VIEW Customer_Order_View AS
SELECT
c.customer_name,
o.order_id,
o.order_date,
o.status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;


-- DISPLAY VIEW
SELECT * FROM Customer_Order_View;


-- PRODUCT REVENUE VIEW
CREATE VIEW Product_Revenue_View AS
SELECT
p.product_name,
p.category,
SUM(oi.quantity * oi.unit_price) AS Total_Revenue
FROM Products p
INNER JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category;


-- DISPLAY PRODUCT REVENUE VIEW
SELECT * FROM Product_Revenue_View;


-- =====================================================
-- 15. INDEXING AND QUERY OPTIMIZATION
-- =====================================================

-- CREATE INDEX ON CUSTOMER CITY
CREATE INDEX idx_customer_city
ON Customers(city);


-- CREATE INDEX ON PRODUCT CATEGORY
CREATE INDEX idx_product_category
ON Products(category);


-- CREATE INDEX ON ORDER DATE
CREATE INDEX idx_order_date
ON Orders(order_date);


-- CHECK QUERY EXECUTION PLAN
EXPLAIN
SELECT * FROM Customers
WHERE city = 'Pune';


-- =====================================================
-- 16. ADDITIONAL DATA ANALYSIS
-- =====================================================

-- TOTAL ORDERS BY CUSTOMER
SELECT
c.customer_name,
COUNT(o.order_id) AS Total_Orders
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- TOP REVENUE GENERATING PRODUCTS
SELECT
p.product_name,
SUM(oi.quantity * oi.unit_price) AS Revenue
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Revenue DESC
LIMIT 3;


-- AVERAGE REVENUE PER USER
SELECT
SUM(oi.quantity * oi.unit_price) /
COUNT(DISTINCT o.customer_id)
AS Average_Revenue_Per_User
FROM Orders o
JOIN Order_Items oi
ON o.order_id = oi.order_id;


-- ORDERS BY STATUS
SELECT
status,
COUNT(*) AS Total_Orders
FROM Orders
GROUP BY status;


-- =====================================================
-- 17. FINAL VERIFICATION
-- =====================================================

SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;

SELECT * FROM Customer_Order_View;
SELECT * FROM Product_Revenue_View;

-- =====================================================
-- PROJECT COMPLETED
-- =====================================================
