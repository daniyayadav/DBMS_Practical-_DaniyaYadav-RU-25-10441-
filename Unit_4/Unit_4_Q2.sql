
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 4
-- Question: 4.2
-- Practical: Normalization

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Customer_City VARCHAR(100)
);

CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Unit_Price NUMERIC(10,2)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE,
    Customer_ID INT REFERENCES Customer(Customer_ID)
);

CREATE TABLE Order_Details (
    Order_ID INT REFERENCES Orders(Order_ID),
    Product_ID INT REFERENCES Product(Product_ID),
    Quantity INT CHECK (Quantity > 0),
    PRIMARY KEY (Order_ID, Product_ID)
);

INSERT INTO Customer VALUES
(1, 'Aman', 'Bhopal'),
(2, 'Riya', 'Indore'),
(3, 'Rahul', 'Raipur');

INSERT INTO Product VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1500);

INSERT INTO Orders VALUES
(201, '2026-12-01', 1),
(202, '2026-12-05', 2),
(203, '2026-12-10', 3);

INSERT INTO Order_Details VALUES
(201, 101, 1),
(201, 102, 2),
(202, 103, 1),
(203, 101, 1);

-- Display normalized tables

SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Details;

-- Display complete order information

SELECT
    Orders.Order_ID,
    Orders.Order_Date,
    Customer.Customer_Name,
    Product.Product_Name,
    Product.Unit_Price,
    Order_Details.Quantity
FROM Orders
JOIN Customer USING(Customer_ID)
JOIN Order_Details USING(Order_ID)
JOIN Product USING(Product_ID);
