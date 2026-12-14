# E-Commerce SQL Data Analysis

A beginner-friendly SQL project demonstrating how to create, query, and
analyze a relational e-commerce database using **MySQL**. It covers
`SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, aggregate functions, joins,
subqueries, views, indexes, and `EXPLAIN`.

## 1. Project Overview

**Objective:** Use SQL queries to extract, manipulate, and analyze
structured data stored in a database.

**Business scenario:** A small e-commerce business wants to analyze its
customers, products, orders, and sales. The database supports questions
such as: - How many customers and products are recorded? - Which
products generate the most revenue? - Which customers have placed
orders? - What is the total recorded revenue and average product
price? - How many orders does each customer have? - Which products cost
more than the average product price?

**Technology:** MySQL Server and MySQL Workbench.

## 2. Project Structure

``` text
Task_3_SQL_Data_Analysis/
├── Ecommerce_SQL_Analysis.sql
├── README.md
└── Screenshots/
    ├── 01_Database_Creation.png
    ├── 02_Table_Creation.png
    ├── 03_Sample_Data.png
    ├── 04_Basic_Queries.png
    ├── 05_Aggregate_Functions.png
    ├── 06_Join_Operations.png
    ├── 07_Subqueries.png
    ├── 08_Views.png
    └── 09_Indexes_Explain.png
```

The SQL file contains the database setup, sample records, and analysis
queries. The screenshots folder should contain genuine screenshots of
the executed queries and their outputs.

## 3. Database Design

The database is named `Ecommerce_SQL_Database` and contains four related
tables.

### Customers

Stores customer details.

  Column            Type           Description
  ----------------- -------------- ---------------------------------
  `customer_id`     INT            Unique customer ID; primary key
  `customer_name`   VARCHAR(100)   Customer name
  `email`           VARCHAR(100)   Email address
  `city`            VARCHAR(50)    Customer city

### Products

Stores product details.

  Column           Type            Description
  ---------------- --------------- --------------------------------
  `product_id`     INT             Unique product ID; primary key
  `product_name`   VARCHAR(100)    Product name
  `category`       VARCHAR(50)     Product category
  `price`          DECIMAL(10,2)   Listed product price

### Orders

Stores order-level details.

  Column          Type          Description
  --------------- ------------- --------------------------------------------
  `order_id`      INT           Unique order ID; primary key
  `customer_id`   INT           Customer who placed the order; foreign key
  `order_date`    DATE          Order date
  `status`        VARCHAR(30)   Order status

The `customer_id` foreign key references `Customers(customer_id)`.

### Order_Items

Stores the products and quantities included in each order.

  Column            Type            Description
  ----------------- --------------- -----------------------------------
  `order_item_id`   INT             Unique order-item ID; primary key
  `order_id`        INT             Related order; foreign key
  `product_id`      INT             Related product; foreign key
  `quantity`        INT             Number of units
  `unit_price`      DECIMAL(10,2)   Recorded unit price for the order

The `order_id` references `Orders(order_id)`, and `product_id`
references `Products(product_id)`.

### Table relationships

``` text
Customers
   |
   +----< Orders
              |
              +----< Order_Items >---- Products
```

One customer can place multiple orders. One order can contain multiple
order items. A product can appear in multiple order items. `Order_Items`
connects orders and products. Primary keys uniquely identify records,
while foreign keys maintain relationships.

## 4. Requirements and Downloads

Install: 1. **MySQL Server** -- stores the database and executes SQL
statements. 2. **MySQL Workbench** -- graphical application for writing
and running SQL.

Official downloads: - MySQL Server:
https://dev.mysql.com/downloads/mysql/ - MySQL Workbench:
https://dev.mysql.com/downloads/workbench/

Make sure the MySQL Server service is running and that you can connect
to it through Workbench.

## 5. Installation and Execution

1.  Install MySQL Server. During configuration, set a root password and
    remember it.
2.  Install and open MySQL Workbench.
3.  Select your local MySQL connection and enter the password if
    prompted.
4.  Open `Ecommerce_SQL_Analysis.sql`, or create a new SQL tab and paste
    the script.
5.  Review the database reset statement at the beginning before
    executing.
6.  Execute the complete script using Workbench's **Execute All**
    command. You may also run selected sections individually.
7.  Review the Action Output panel for errors and the result grids for
    query outputs.

### Important database reset warning

The script begins with:

``` sql
DROP DATABASE IF EXISTS Ecommerce_SQL_Database;
```

This permanently deletes the existing `Ecommerce_SQL_Database`,
including its tables and records, before recreating it. Use this only
when you intend to reset this practice project. Back up any data you
need first. To preserve an existing database, remove the `DROP DATABASE`
statement and use an appropriate database name.

### Verify the setup

Run:

``` sql
USE Ecommerce_SQL_Database;
SHOW TABLES;
```

The four expected tables are `Customers`, `Products`, `Orders`, and
`Order_Items`.

Inspect their data:

``` sql
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
```

## 6. SQL Concepts Demonstrated

### SELECT

Retrieves data from a table.

``` sql
SELECT * FROM Customers;
```

The `*` selects all columns.

### WHERE

Filters rows using a condition.

``` sql
SELECT *
FROM Customers
WHERE city = 'Pune';
```

Returns customers whose city is Pune.

### ORDER BY

Sorts query results.

``` sql
SELECT *
FROM Products
ORDER BY price DESC;
```

`DESC` sorts highest to lowest; `ASC` sorts lowest to highest.

### GROUP BY

Groups rows that share a value, often for aggregate calculations.

``` sql
SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;
```

Counts products in each category.

### Aggregate functions

The project uses: - `SUM()` -- calculates a total. - `AVG()` --
calculates an average. - `COUNT()` -- counts rows or values. - `MIN()`
-- returns the smallest value. - `MAX()` -- returns the largest value.

Example:

``` sql
SELECT SUM(quantity * unit_price) AS Total_Revenue
FROM Order_Items;
```

Calculates the total value of all recorded order items.

### JOIN operations

JOINs combine related records from different tables.

-   **INNER JOIN:** returns rows with matching values in both joined
    tables.
-   **LEFT JOIN:** returns every row from the left table and matching
    rows from the right table. Unmatched right-side columns are `NULL`.
-   **RIGHT JOIN:** returns every row from the right table and matching
    rows from the left table. Unmatched left-side columns are `NULL`.

The script also contains a multi-table join combining customers, orders,
order items, and products.

### Subqueries

A subquery is a query nested inside another SQL statement.

``` sql
SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);
```

The inner query calculates the average product price. The outer query
returns products priced above that average.

### Views

A view is a named query that can be used like a virtual table. The
project creates:

-   `Customer_Order_View` -- displays customer names and order details.
-   `Product_Revenue_View` -- displays product names, categories, and
    calculated revenue.

Read the views with:

``` sql
SELECT * FROM Customer_Order_View;
SELECT * FROM Product_Revenue_View;
```

A normal view stores its query definition, not a separate copy of the
result data.

### Indexes

An index can help MySQL locate rows more efficiently for suitable
queries. The script creates indexes on `Customers(city)`,
`Products(category)`, and `Orders(order_date)`.

Example:

``` sql
CREATE INDEX idx_customer_city
ON Customers(city);
```

Indexes use storage and can add work to inserts, updates, and deletes.
An index does not guarantee that MySQL will use it for every query.

### EXPLAIN

`EXPLAIN` displays the execution plan MySQL expects to use.

``` sql
EXPLAIN
SELECT *
FROM Customers
WHERE city = 'Pune';
```

Use the output to inspect how MySQL plans to access the table and
whether an index may be considered.

## 7. Sample Data

The supplied SQL script inserts the following records:

  Table           Number of records
  ------------- -------------------
  Customers                       5
  Products                        5
  Orders                          5
  Order_Items                     6

### Customers

    ID Name    City
  ---- ------- --------
     1 Rahul   Pune
     2 Amit    Mumbai
     3 Priya   Pune
     4 Sneha   Delhi
     5 Karan   Mumbai

### Products

     ID Product      Category         Price
  ----- ------------ ------------- --------
    101 Laptop       Electronics     50,000
    102 Mouse        Electronics        800
    103 Chair        Furniture        5,000
    104 Desk         Furniture       10,000
    105 Headphones   Electronics      2,000

The order and order-item records are included in the SQL script.

## 8. Expected Results

Use these values to verify the supplied sample data and analysis
queries.

  Analysis                                  Expected result
  --------------------------------------- -----------------
  Total customers                                         5
  Total products                                          5
  Total orders                                            5
  Total order items                                       6
  Total recorded order-item revenue                 120,600
  Average product price                              13,560
  Lowest product price                                  800
  Highest product price                              50,000
  Average revenue per ordering customer              30,150

### Revenue by product

  Product        Revenue
  ------------ ---------
  Laptop         100,000
  Desk            10,000
  Chair            5,000
  Headphones       4,000
  Mouse            1,600

### Orders by customer

  Customer     Number of orders
  ---------- ------------------
  Rahul                       2
  Amit                        1
  Priya                       1
  Sneha                       1
  Karan                       0

**Interpretation:** The revenue query includes all rows in
`Order_Items`, including the item associated with the pending order. It
does not filter by order status. The average revenue per user query
divides total recorded order-item revenue by the four distinct customers
who placed orders, not by all five registered customers.

## 9. Business Analysis Questions

  -----------------------------------------------------------------------
  Business question                   SQL technique
  ----------------------------------- -----------------------------------
  Which customers are from Pune?      `WHERE`

  Which product is most expensive?    `ORDER BY`

  How many products are in each       `GROUP BY`, `COUNT()`
  category?                           

  What is the total recorded revenue? `SUM()`

  What is the average product price?  `AVG()`

  Which customers have placed orders? JOIN / subquery

  Which customers have no orders?     `LEFT JOIN`

  Which products are above average    Subquery
  price?                              

  What revenue does each product      JOIN, `SUM()`, `GROUP BY`
  generate?                           

  How can customer-order results be   View
  reused?                             

  How can a city filter be supported  `CREATE INDEX`, `EXPLAIN`
  by an index?                        
  -----------------------------------------------------------------------

## 10. Screenshots for Submission

The assignment requires a SQL file and screenshots of query outputs.
Capture screenshots from your own MySQL Workbench session after
executing the relevant statements.

Recommended screenshots:

1.  Database creation and selected database.
2.  Creation of all four tables.
3.  Sample records displayed using `SELECT`.
4.  Filtering and sorting using `WHERE` and `ORDER BY`.
5.  Grouping and aggregate-function results.
6.  INNER JOIN, LEFT JOIN, and RIGHT JOIN results.
7.  Subquery results.
8.  View creation and view output.
9.  Index creation and `EXPLAIN` output.

Where possible, keep the SQL query visible above the result grid. Ensure
the output is readable and the screenshot shows successful execution. Do
not use illustrative images as proof of execution.

## 11. Troubleshooting

**Access denied for user:** Check that MySQL Server is running and that
you entered the correct username and password.

**No database selected:** Run `USE Ecommerce_SQL_Database;`.

**Table already exists:** Check whether the initial database reset
statement was executed. Remember that it deletes the existing project
database.

**Cannot add or update a child row:** A foreign-key value must refer to
a record that already exists in the parent table. Insert customers and
products before their related orders and order items.

**Query returns no rows:** Check spelling, text values, filter
conditions, and whether sample data was inserted.

**View already exists:** If you rerun only the view section, an existing
view may cause an error. For a fresh run, execute the full reset script,
or drop the relevant view before recreating it.

## 12. Interview Questions and Answers

### 1. What is the difference between WHERE and HAVING?

`WHERE` filters individual rows before grouping. `HAVING` filters groups
after `GROUP BY` and is commonly used with aggregate conditions.

### 2. What are the different types of joins?

-   `INNER JOIN` -- returns matching records from both tables.
-   `LEFT JOIN` -- returns all records from the left table and matching
    records from the right table.
-   `RIGHT JOIN` -- returns all records from the right table and
    matching records from the left table.
-   `FULL OUTER JOIN` -- returns matching and non-matching records from
    both tables. MySQL does not provide direct `FULL OUTER JOIN` syntax;
    it can be emulated using a `UNION` of left-join and right-join
    results.

### 3. How do you calculate average revenue per user in SQL?

Calculate total revenue and divide it by the number of distinct
customers who placed orders. The project demonstrates this with `SUM()`,
`COUNT(DISTINCT ...)`, and a JOIN.

### 4. What are subqueries?

Subqueries are SQL queries written inside another SQL query. They
provide intermediate results that the outer query uses.

### 5. How do you optimize a SQL query?

Use suitable indexes, select only required columns, filter data
appropriately, use correct join conditions, and inspect execution plans
with `EXPLAIN`. Measure performance instead of assuming an index always
improves it.

### 6. What is a view in SQL?

A view is a virtual table defined by a SQL query. It simplifies repeated
queries and provides a reusable way to present selected data.

### 7. How would you handle NULL values in SQL?

Use `IS NULL` to find NULL values, `IS NOT NULL` to exclude them, and
functions such as `COALESCE()` to substitute a fallback value.

``` sql
SELECT
    customer_name,
    COALESCE(city, 'Unknown') AS City
FROM Customers;
```

## 13. Learning Outcomes

After completing this project, a learner should be able to:

-   Create and select a relational database.
-   Design tables with primary and foreign keys.
-   Insert and retrieve structured records.
-   Filter, sort, and group query results.
-   Apply aggregate functions for data analysis.
-   Combine tables using different JOIN operations.
-   Write and understand subqueries.
-   Create and query reusable views.
-   Create indexes and inspect query plans using `EXPLAIN`.
-   Interpret basic e-commerce sales information using SQL.

## 14. Conclusion

The E-Commerce SQL Data Analysis project demonstrates how SQL can manage
and analyze structured business data. By creating a relational database
containing customers, products, orders, and order items, the project
applies fundamental SQL concepts to practical e-commerce questions.

It provides hands-on experience with data retrieval, filtering,
aggregation, joins, subqueries, views, and indexing. These skills form a
useful foundation for database management, data analysis, and backend
application development.

------------------------------------------------------------------------

**Project:** Task 3 -- SQL for Data Analysis\
**Database:** `Ecommerce_SQL_Database`\
**Database system:** MySQL\
**SQL script:** `Ecommerce_SQL_Analysis.sql`
