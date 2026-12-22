```sql
/*
============================================================
Name       : Sunidhi Chauhan
ERP ID     : RU-25-11491
Unit       : 3
Question   : 3.2
Title      : Retail Analytics Using Joins, Subqueries
             and Aggregate Functions
DBMS       : PostgreSQL
============================================================

QUESTION:
Design a Retail Management Database using Customer,
Product, Orders and Order_Details tables.

Perform retail data analysis using:
1. INNER JOIN
2. LEFT JOIN
3. RIGHT JOIN
4. FULL OUTER JOIN
5. Subqueries
6. Aggregate functions such as COUNT, SUM, AVG, MIN, MAX
7. GROUP BY and HAVING clauses.

============================================================
*/

-- STEP 1: CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS retail_analytics;

SET search_path TO retail_analytics;

-- STEP 2: CREATE CUSTOMER TABLE

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);

-- STEP 3: CREATE PRODUCT TABLE

CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2) CHECK (Price > 0),
    Stock INT CHECK (Stock >= 0)
);

-- STEP 4: CREATE ORDERS TABLE

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE DEFAULT CURRENT_DATE,
    Order_Status VARCHAR(20)
        CHECK (Order_Status IN ('Pending', 'Completed', 'Cancelled')),

    FOREIGN KEY (Customer_ID)
        REFERENCES Customer(Customer_ID)
);

-- STEP 5: CREATE ORDER_DETAILS TABLE

CREATE TABLE Order_Details (
    Order_Detail_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT CHECK (Quantity > 0),
    Unit_Price DECIMAL(10,2) CHECK (Unit_Price > 0),

    FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID),

    FOREIGN KEY (Product_ID)
        REFERENCES Product(Product_ID),

    UNIQUE (Order_ID, Product_ID)
);

-- STEP 6: INSERT CUSTOMER RECORDS

INSERT INTO Customer VALUES
(1, 'Aman Kumar', 'aman@gmail.com', 'Delhi'),
(2, 'Riya Sharma', 'riya@gmail.com', 'Mumbai'),
(3, 'Rahul Verma', 'rahul@gmail.com', 'Patna'),
(4, 'Priya Singh', 'priya@gmail.com', 'Raipur'),
(5, 'Neha Gupta', 'neha@gmail.com', 'Bhopal');

-- STEP 7: INSERT PRODUCT RECORDS

INSERT INTO Product VALUES
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Smartphone', 'Electronics', 25000, 20),
(103, 'Headphones', 'Accessories', 2000, 30),
(104, 'Keyboard', 'Accessories', 1500, 25),
(105, 'Office Chair', 'Furniture', 8000, 15);

-- STEP 8: INSERT ORDER RECORDS

INSERT INTO Orders VALUES
(201, 1, '2026-12-01', 'Completed'),
(202, 2, '2026-12-02', 'Completed'),
(203, 3, '2026-12-03', 'Pending'),
(204, 1, '2026-12-04', 'Completed');

-- STEP 9: INSERT ORDER DETAILS

INSERT INTO Order_Details VALUES
(1, 201, 101, 1, 55000),
(2, 201, 103, 2, 2000),
(3, 202, 102, 1, 25000),
(4, 203, 104, 2, 1500),
(5, 204, 105, 1, 8000);

-- STEP 10: DISPLAY ALL TABLES

SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Details;

-- STEP 11: INNER JOIN
-- Display customers who have placed orders.

SELECT
    Customer.Customer_Name,
    Orders.Order_ID,
    Orders.Order_Date
FROM Customer
INNER JOIN Orders
    ON Customer.Customer_ID = Orders.Customer_ID;

-- STEP 12: LEFT JOIN
-- Display all customers, including those without orders.

SELECT
    Customer.Customer_Name,
    Orders.Order_ID
FROM Customer
LEFT JOIN Orders
    ON Customer.Customer_ID = Orders.Customer_ID;

-- STEP 13: RIGHT JOIN
-- Display all orders and their customer details.

SELECT
    Customer.Customer_Name,
    Orders.Order_ID
FROM Customer
RIGHT JOIN Orders
    ON Customer.Customer_ID = Orders.Customer_ID;

-- STEP 14: FULL OUTER JOIN

SELECT
    Customer.Customer_Name,
    Orders.Order_ID
FROM Customer
FULL OUTER JOIN Orders
    ON Customer.Customer_ID = Orders.Customer_ID;

-- STEP 15: MULTIPLE TABLE JOIN
-- Display complete order details.

SELECT
    Customer.Customer_Name,
    Orders.Order_ID,
    Product.Product_Name,
    Order_Details.Quantity,
    Order_Details.Unit_Price,
    (Order_Details.Quantity * Order_Details.Unit_Price)
        AS Total_Amount
FROM Customer
INNER JOIN Orders
    ON Customer.Customer_ID = Orders.Customer_ID
INNER JOIN Order_Details
    ON Orders.Order_ID = Order_Details.Order_ID
INNER JOIN Product
    ON Order_Details.Product_ID = Product.Product_ID;

-- STEP 16: AGGREGATE FUNCTIONS

-- Total number of customers

SELECT COUNT(*) AS Total_Customers
FROM Customer;

-- Average product price

SELECT AVG(Price) AS Average_Product_Price
FROM Product;

-- Maximum product price

SELECT MAX(Price) AS Maximum_Price
FROM Product;

-- Minimum product price

SELECT MIN(Price) AS Minimum_Price
FROM Product;

-- Total available stock

SELECT SUM(Stock) AS Total_Stock
FROM Product;

-- STEP 17: GROUP BY
-- Count products in each category.

SELECT
    Category,
    COUNT(*) AS Total_Products
FROM Product
GROUP BY Category;

-- STEP 18: HAVING
-- Display categories having more than one product.

SELECT
    Category,
    COUNT(*) AS Total_Products
FROM Product
GROUP BY Category
HAVING COUNT(*) > 1;

-- STEP 19: SUBQUERY
-- Find products having price greater than average price.

SELECT Product_Name, Price
FROM Product
WHERE Price > (
    SELECT AVG(Price)
    FROM Product
);

-- STEP 20: SUBQUERY
-- Find customers who have placed at least one order.

SELECT Customer_Name
FROM Customer
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Orders
);

-- STEP 21: TOTAL SALES PER CUSTOMER

SELECT
    Customer.Customer_Name,
    SUM(Order_Details.Quantity * Order_Details.Unit_Price)
        AS Total_Sales
FROM Customer
INNER JOIN Orders
    ON Customer.Customer_ID = Orders.Customer_ID
INNER JOIN Order_Details
    ON Orders.Order_ID = Order_Details.Order_ID
GROUP BY Customer.Customer_Name;

-- STEP 22: ORDER-WISE TOTAL AMOUNT

SELECT
    Order_ID,
    SUM(Quantity * Unit_Price) AS Order_Total
FROM Order_Details
GROUP BY Order_ID;

-- STEP 23: DISPLAY PRODUCTS WITH LOW STOCK

SELECT Product_Name, Stock
FROM Product
WHERE Stock < 20;

-- STEP 24: FINAL RECORD COUNTS

SELECT COUNT(*) AS Total_Customers FROM Customer;
SELECT COUNT(*) AS Total_Products FROM Product;
SELECT COUNT(*) AS Total_Orders FROM Orders;
SELECT COUNT(*) AS Total_Order_Details FROM Order_Details;

/*
============================================================
EXPECTED FINAL RECORD COUNTS

Customer       : 5
Product        : 5
Orders         : 4
Order_Details  : 5

============================================================
END OF UNIT 3 - QUESTION 3.2
============================================================
*/
```
