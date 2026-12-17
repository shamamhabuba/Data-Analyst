CREATE DATABASE module9_sql;
USE module9_sql;

– Create Customers table
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(50)
);

-- STEP 3: Create Orders table
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product VARCHAR(100),
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
);

-- STEP 4: Insert 10 customers
INSERT INTO Customers (Customer_ID, Customer_Name, City)
VALUES
(1, 'John Smith', 'Tallinn'),
(2, 'Mary Johnson', 'Tartu'),
(3, 'David Brown', 'Parnu'),
(4, 'Sarah Wilson', 'Narva'),
(5, 'Michael Davis', 'Tallinn'),
(6, 'Emma Miller', 'Tartu'),
(7, 'James Taylor', 'Viljandi'),
(8, 'Olivia Anderson', 'Parnu'),
(9, 'Daniel Thomas', 'Narva'),
(10, 'Sophia Moore', 'Tallinn');

-- STEP 5: Insert 20 orders
INSERT INTO Orders
(Order_ID, Customer_ID, Product, Quantity, Price)
VALUES
(101, 1, 'Laptop', 1, 850.00),
(102, 2, 'Mouse', 2, 15.50),
(103, 3, 'Keyboard', 1, 35.00),
(104, 4, 'Monitor', 2, 180.00),
(105, 5, 'Headphones', 1, 45.00),
(106, 1, 'USB Cable', 3, 8.00),
(107, 6, 'Laptop', 1, 920.00),
(108, 7, 'Mouse', 4, 12.00),
(109, 8, 'Keyboard', 2, 30.00),
(110, 9, 'Monitor', 1, 200.00),
(111, 10, 'Headphones', 2, 50.00),
(112, 2, 'Laptop', 1, 780.00),
(113, 3, 'Mouse', 3, 14.00),
(114, 4, 'USB Cable', 5, 7.50),
(115, 5, 'Keyboard', 1, 40.00),
(116, 6, 'Monitor', 1, 190.00),
(117, 7, 'Headphones', 2, 55.00),
(118, 8, 'Laptop', 1, 880.00),
(119, 9, 'Mouse', 2, 16.00),
(120, 10, 'USB Cable', 4, 9.00);

-- STEP 6: Check the records
SELECT * FROM Customers;
SELECT * FROM Orders;

-- STEP 7: INNER JOIN
SELECT
    Customers.Customer_Name,
    Customers.City,
    Orders.Product,
    Orders.Quantity,
    Orders.Price
FROM Customers
INNER JOIN Orders
    ON Customers.Customer_ID = Orders.Customer_ID;

-- STEP 8: LEFT JOIN
SELECT
    Customers.Customer_Name,
    Customers.City,
    Orders.Product,
    Orders.Quantity,
    Orders.Price
FROM Customers
LEFT JOIN Orders
    ON Customers.Customer_ID = Orders.Customer_ID;

-- Select the database
USE module9_sql;


-- STEP 4: Product-wise Sales Analysis
-- Calculate total sales for each product
SELECT
    Product,
    SUM(Quantity * Price) AS Total_Sales
FROM Orders
GROUP BY Product
ORDER BY Total_Sales DESC;


-- STEP 5: Product-wise Quantity Analysis
-- Calculate total quantity sold for each product
SELECT
    Product,
    SUM(Quantity) AS Total_Quantity
FROM Orders
GROUP BY Product;


-- STEP 6: Filter Grouped Results
-- Find products with total sales greater than 100,000
SELECT
    Product,
    SUM(Quantity * Price) AS Total_Sales
FROM Orders
GROUP BY Product
HAVING SUM(Quantity * Price) > 100000
ORDER BY Total_Sales DESC;


-- STEP 7: Customer-wise Sales Analysis
-- Calculate total sales for each customer
SELECT
    Customers.Customer_Name,
    SUM(Orders.Quantity * Orders.Price) AS Total_Sales
FROM Customers
INNER JOIN Orders
    ON Customers.Customer_ID = Orders.Customer_ID
GROUP BY Customers.Customer_ID, Customers.Customer_Name
ORDER BY Total_Sales DESC;


-- STEP 8: Subquery Practice
-- Find customers whose total sales exceed
-- the average total sales of all customers
SELECT
    Customer_Name,
    Total_Sales
FROM (
    SELECT
        Customers.Customer_ID,
        Customers.Customer_Name,
        SUM(Orders.Quantity * Orders.Price) AS Total_Sales
    FROM Customers
    INNER JOIN Orders
        ON Customers.Customer_ID = Orders.Customer_ID
    GROUP BY Customers.Customer_ID, Customers.Customer_Name
) AS Customer_Sales
WHERE Total_Sales > (
    SELECT AVG(Total_Sales)
    FROM (
        SELECT
            SUM(Orders.Quantity * Orders.Price) AS Total_Sales
        FROM Customers
        INNER JOIN Orders
            ON Customers.Customer_ID = Orders.Customer_ID
        GROUP BY Customers.Customer_ID
    ) AS Average_Sales
)
ORDER BY Total_Sales DESC;


-- STEP 9: Final SQL Query
-- Display customer name, product, and total sales
SELECT
    Customers.Customer_Name,
    Orders.Product,
    SUM(Orders.Quantity * Orders.Price) AS Total_Sales
FROM Customers
INNER JOIN Orders
    ON Customers.Customer_ID = Orders.Customer_ID
GROUP BY
    Customers.Customer_ID,
    Customers.Customer_Name,
    Orders.Product
ORDER BY Total_Sales DESC;

