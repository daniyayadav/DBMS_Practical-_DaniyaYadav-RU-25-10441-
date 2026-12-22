
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 3
-- Question: 3.2
-- Practical: Retail Analytics

CREATE DATABASE retail_db;

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Price NUMERIC(10,2)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT REFERENCES Customer(Customer_ID),
    Order_Date DATE
);

CREATE TABLE Order_Item (
    Item_ID INT PRIMARY KEY,
    Order_ID INT REFERENCES Orders(Order_ID),
    Product_ID INT REFERENCES Product(Product_ID),
    Quantity INT CHECK (Quantity > 0)
);

INSERT INTO Customer VALUES
(1, 'Aman', 'Bhopal'),
(2, 'Riya', 'Indore'),
(3, 'Rahul', 'Raipur'),
(4, 'Priya', 'Delhi');

INSERT INTO Product VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mouse', 'Electronics', 500),
(103, 'Chair', 'Furniture', 3000),
(104, 'Table', 'Furniture', 7000),
(105, 'Keyboard', 'Electronics', 1500);

INSERT INTO Orders VALUES
(201, 1, '2026-12-01'),
(202, 2, '2026-12-05'),
(203, 1, '2026-12-10'),
(204, 3, '2026-11-15');

INSERT INTO Order_Item VALUES
(1, 201, 101, 1),
(2, 201, 102, 2),
(3, 202, 103, 2),
(4, 203, 105, 1),
(5, 204, 104, 1);

-- 1. Customer-wise order totals

SELECT
    Customer.Customer_Name,
    SUM(Product.Price * Order_Item.Quantity) AS Total_Amount
FROM Customer
JOIN Orders ON Customer.Customer_ID = Orders.Customer_ID
JOIN Order_Item ON Orders.Order_ID = Order_Item.Order_ID
JOIN Product ON Order_Item.Product_ID = Product.Product_ID
GROUP BY Customer.Customer_Name;

-- 2. Products never ordered

SELECT Product_Name
FROM Product
WHERE Product_ID NOT IN (
    SELECT Product_ID FROM Order_Item
);

-- 3. Highest-value order

SELECT
    Orders.Order_ID,
    SUM(Product.Price * Order_Item.Quantity) AS Total
FROM Orders
JOIN Order_Item ON Orders.Order_ID = Order_Item.Order_ID
JOIN Product ON Order_Item.Product_ID = Product.Product_ID
GROUP BY Orders.Order_ID
ORDER BY Total DESC
LIMIT 1;

-- 4. Monthly revenue

SELECT
    TO_CHAR(Orders.Order_Date, 'YYYY-MM') AS Month,
    SUM(Product.Price * Order_Item.Quantity) AS Revenue
FROM Orders
JOIN Order_Item ON Orders.Order_ID = Order_Item.Order_ID
JOIN Product ON Order_Item.Product_ID = Product.Product_ID
GROUP BY TO_CHAR(Orders.Order_Date, 'YYYY-MM');

-- 5. Category-wise sales

SELECT
    Product.Category,
    SUM(Product.Price * Order_Item.Quantity) AS Sales
FROM Product
JOIN Order_Item ON Product.Product_ID = Order_Item.Product_ID
GROUP BY Product.Category;

-- 6. Customers spending above average

SELECT Customer_Name
FROM Customer
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Orders
    JOIN Order_Item USING(Order_ID)
    JOIN Product USING(Product_ID)
    GROUP BY Customer_ID
    HAVING SUM(Price * Quantity) >
    (
        SELECT AVG(Customer_Total)
        FROM (
            SELECT SUM(Price * Quantity) AS Customer_Total
            FROM Orders
            JOIN Order_Item USING(Order_ID)
            JOIN Product USING(Product_ID)
            GROUP BY Customer_ID
        ) AS Average_Table
    )
);

-- 7. LEFT JOIN

SELECT Customer_Name, Order_ID
FROM Customer
LEFT JOIN Orders
ON Customer.Customer_ID = Orders.Customer_ID;
