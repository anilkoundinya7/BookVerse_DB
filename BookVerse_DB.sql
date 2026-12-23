CREATE DATABASE BookVerse_DB;
USE BookVerse_DB;

SHOW DATABASES;
SELECT DATABASE();

CREATE TABLE Books
(
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(250) NOT NULL,
    Author VARCHAR(150) NOT NULL,
    Genre VARCHAR(80),
    Published_Year YEAR,
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Customers
(
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(120),
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(20),
    City VARCHAR(100),
    Country VARCHAR(100)
);

CREATE TABLE Orders
(
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),

    CONSTRAINT FK_Order_Customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT FK_Order_Book
        FOREIGN KEY (Book_ID)
        REFERENCES Books(Book_ID)
);

SHOW TABLES;

DESC Books;
DESC Customers;
DESC Orders;

SHOW CREATE TABLE Orders;

CREATE DATABASE BookVerse_DB;

USE BookVerse_DB;

CREATE TABLE Books
(
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(250) NOT NULL,
    Author VARCHAR(150) NOT NULL,
    Genre VARCHAR(80),
    Published_Year YEAR,
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Customers
(
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(120),
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(20),
    City VARCHAR(100),
    Country VARCHAR(100)
);

CREATE TABLE Orders
(
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),

    CONSTRAINT FK_Order_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT FK_Order_Book
        FOREIGN KEY(Book_ID)
        REFERENCES Books(Book_ID)
);


SELECT COUNT(*) AS Total_Books
FROM Books;

SELECT COUNT(*) AS Total_Customers
FROM Customers;

SELECT COUNT(*) AS Total_Orders
FROM Orders;

DESC Books;

DESC Customers;

DESC Orders;

SELECT *
FROM Books
WHERE Book_ID IS NULL
   OR Title IS NULL
   OR Author IS NULL;

SELECT *
FROM Customers
WHERE Customer_ID IS NULL;

SELECT *
FROM Orders
WHERE Order_ID IS NULL
   OR Customer_ID IS NULL
   OR Book_ID IS NULL;
   
   SELECT Book_ID, COUNT(*)
FROM Books
GROUP BY Book_ID
HAVING COUNT(*) > 1;

SELECT Customer_ID, COUNT(*)
FROM Customers
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

SELECT Order_ID, COUNT(*)
FROM Orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

SELECT o.*
FROM Orders o
LEFT JOIN Customers c
    ON o.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;

SELECT o.*
FROM Orders o
LEFT JOIN Books b
    ON o.Book_ID = b.Book_ID
WHERE b.Book_ID IS NULL;

SELECT
    Book_ID,
    Title,
    Author,
    Genre,
    Published_Year,
    Price,
    Stock,
    COUNT(*) AS Duplicate_Count
FROM Books
GROUP BY
    Book_ID, Title, Author, Genre,
    Published_Year, Price, Stock
HAVING COUNT(*) > 1;

-- 3.1 Total number of books

SELECT COUNT(*) AS Total_Books
FROM Books;

-- 3.2 Total number of customers

SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- 3.3 Total number of orders

SELECT COUNT(*) AS Total_Orders
FROM Orders;

-- 3.4 Different genres available

SELECT DISTINCT Genre
FROM Books
ORDER BY Genre;

-- 3.5 Different countries represented

SELECT DISTINCT Country
FROM Customers
ORDER BY Country;

-- 3.6 Total quantity of books sold

SELECT SUM(Quantity) AS Total_Books_Sold
FROM Orders;

-- 3.7 Total revenue generated

SELECT
    SUM(Total_Amount) AS Total_Revenue
FROM Orders;

-- 3.8 Average Order Value (AOV)

SELECT
    AVG(Total_Amount) AS Average_Order_Value
FROM Orders;

-- 3.9 Find the earliest and latest order dates

SELECT
    MIN(Order_Date) AS First_Order,
    MAX(Order_Date) AS Latest_Order
FROM Orders;

-- 3.10 Find the average book price

SELECT
    AVG(Price) AS Average_Book_Price
FROM Books;

-- 3.11 Find the most expensive book

SELECT *
FROM Books
ORDER BY Price DESC
LIMIT 1;

-- 3.12 Find the cheapest book

SELECT *
FROM Books
ORDER BY Price ASC
LIMIT 1;

-- 3.13 Count customers by country

SELECT
    Country,
    COUNT(*) AS Total_Customers
FROM Customers
GROUP BY Country
ORDER BY Total_Customers DESC;

-- 3.14 Count books by genre

SELECT
    Genre,
    COUNT(*) AS Total_Books
FROM Books
GROUP BY Genre
ORDER BY Total_Books DESC;

-- 3.15 Calculate total inventory value

SELECT
    SUM(Price * Stock) AS Total_Inventory_Value
FROM Books;


-- 4.1 Understand Sales Performance

-- Question 1: What is the overall sales performance?

SELECT
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Total_Amount) AS Total_Revenue,
    AVG(Total_Amount) AS Average_Order_Value
FROM Orders;

-- Question 2: Which books generate the highest revenue?

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY Total_Revenue DESC;

-- Question 3: Which authors generate the highest revenue?

SELECT
    b.Author,
    SUM(o.Quantity) AS Total_Books_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Author
ORDER BY Total_Revenue DESC;

-- Question 4: Which genres generate the highest revenue?

SELECT
    b.Genre,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY Total_Revenue DESC;

-- Question 5: What are the monthly sales trends?

SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Sales_Month,
    SUM(Total_Amount) AS Monthly_Revenue,
    SUM(Quantity) AS Monthly_Quantity_Sold,
    COUNT(Order_ID) AS Total_Orders
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY
    Sales_Year,
    Sales_Month;
    
    -- Question 6: What are the yearly sales trends?
    
    SELECT
    YEAR(Order_Date) AS Sales_Year,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Total_Amount) AS Annual_Revenue
FROM Orders
GROUP BY YEAR(Order_Date)
ORDER BY Sales_Year;

-- Question 7: Which books have the highest sales volume?

SELECT
    b.Book_ID,
    b.Title,
    SUM(o.Quantity) AS Total_Copies_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title
ORDER BY Total_Copies_Sold DESC
LIMIT 10;

-- Question 8: Which orders have the highest transaction value?

SELECT
    Order_ID,
    Order_Date,
    Quantity,
    Total_Amount
FROM Orders
ORDER BY Total_Amount DESC
LIMIT 10;

-- 4.2 Understand Customer Purchasing Behaviour

-- Question 1: How many orders has each customer placed?

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(o.Order_ID) AS Total_Orders
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
ORDER BY Total_Orders DESC;

-- Question 2: Who are the top 10 highest-spending customers?

SELECT
    c.Customer_ID,
    c.Name,
    SUM(o.Total_Amount) AS Total_Spending
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
ORDER BY Total_Spending DESC
LIMIT 10;

-- Question 3: Who are the repeat customers?

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(o.Order_ID) AS Total_Orders
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
HAVING COUNT(o.Order_ID) > 1
ORDER BY Total_Orders DESC;

-- Question 4: What is the average spending per customer?

SELECT
    c.Customer_ID,
    c.Name,
    AVG(o.Total_Amount) AS Average_Spending,
    SUM(o.Total_Amount) AS Total_Spending
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
ORDER BY Average_Spending DESC;

-- Question 5: Which countries generate the highest revenue?

SELECT
    c.Country,
    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Country
ORDER BY Total_Revenue DESC;

-- Question 6: Which cities generate the highest revenue?

SELECT
    c.Country,
    c.City,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Country,
    c.City
ORDER BY Total_Revenue DESC;

-- Question 7: Which customers purchase books from multiple genres?

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(DISTINCT b.Genre) AS Different_Genres,
    GROUP_CONCAT(DISTINCT b.Genre) AS Purchased_Genres
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
JOIN Books b
    ON o.Book_ID = b.Book_ID
GROUP BY
    c.Customer_ID,
    c.Name
HAVING COUNT(DISTINCT b.Genre) > 1
ORDER BY Different_Genres DESC;

-- Question 8: How does customer purchasing behaviour change over time?

SELECT
    c.Customer_ID,
    c.Name,
    YEAR(o.Order_Date) AS Purchase_Year,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Spending
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name,
    YEAR(o.Order_Date)
ORDER BY
    c.Customer_ID,
    Purchase_Year;
    
    -- 4.3 Understand Product and Genre Performance
    
    SELECT
    b.Title,
    b.Author,
    b.Genre,
    SUM(o.Quantity) AS Total_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author,
    b.Genre
ORDER BY Total_Sold DESC
LIMIT 10;

-- Question 2: Which are the top 10 revenue-generating books?

SELECT
    b.Title,
    b.Author,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Question 3: What is the performance of each genre?

SELECT
    b.Genre,
    COUNT(DISTINCT b.Book_ID) AS Total_Books,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY Total_Revenue DESC;

-- Question 4: Which authors sell the most books?

SELECT
    Author,
    COUNT(*) AS Number_Of_Titles,
    SUM(Stock) AS Current_Stock
FROM Books
GROUP BY Author
ORDER BY Number_Of_Titles DESC;

-- Question 5: Which are the most expensive books?

SELECT
    Book_ID,
    Title,
    Author,
    Genre,
    Price
FROM Books
ORDER BY Price DESC
LIMIT 10;

-- Question 6: Which books have the lowest sales?

SELECT
    b.Book_ID,
    b.Title,
    b.Genre,
    COALESCE(SUM(o.Quantity), 0) AS Total_Quantity_Sold
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Genre
ORDER BY Total_Quantity_Sold ASC;

-- Question 7: Which books have never been ordered?

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    b.Genre,
    b.Price,
    b.Stock
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
WHERE o.Order_ID IS NULL;

-- Question 8: Does book price influence sales volume?

SELECT
    b.Book_ID,
    b.Title,
    b.Price,
    COALESCE(SUM(o.Quantity), 0) AS Total_Quantity_Sold,
    COALESCE(SUM(o.Total_Amount), 0) AS Total_Revenue
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Price
ORDER BY b.Price DESC;

-- 4.4 Understand Inventory Position

-- Question 1: What is the current stock of each book?

SELECT
    Book_ID,
    Title,
    Genre,
    Stock
FROM Books
ORDER BY Stock ASC;

-- Question 2: Which books have low stock?

SELECT
    Book_ID,
    Title,
    Genre,
    Stock
FROM Books
WHERE Stock <= 10
ORDER BY Stock ASC;

-- Question 3: How much inventory is available in each genre?

SELECT
    Genre,
    COUNT(*) AS Total_Books,
    SUM(Stock) AS Total_Stock
FROM Books
GROUP BY Genre
ORDER BY Total_Stock DESC;

-- Question 4: What is the inventory value by genre?

SELECT
    Genre,
    SUM(Stock) AS Total_Stock,
    SUM(Price * Stock) AS Inventory_Value
FROM Books
GROUP BY Genre
ORDER BY Inventory_Value DESC;

-- Question 5: Which authors have the highest inventory value?

SELECT
    Author,
    SUM(Stock) AS Total_Stock,
    SUM(Price * Stock) AS Inventory_Value
FROM Books
GROUP BY Author
ORDER BY Inventory_Value DESC;

-- Question 6: Which books have the highest inventory value?

SELECT
    Book_ID,
    Title,
    Author,
    Stock,
    Price,
    (Stock * Price) AS Inventory_Value
FROM Books
ORDER BY Inventory_Value DESC
LIMIT 10;

-- Question 7: Which books have high stock but low sales?

SELECT
    b.Book_ID,
    b.Title,
    b.Stock,
    COALESCE(SUM(o.Quantity), 0) AS Total_Sold
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Stock
HAVING b.Stock > 50
   AND COALESCE(SUM(o.Quantity), 0) < 5
ORDER BY b.Stock DESC;

-- Question 8: Which books have low stock but high sales?

SELECT
    b.Book_ID,
    b.Title,
    b.Stock,
    SUM(o.Quantity) AS Total_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Stock
HAVING b.Stock <= 10
   AND SUM(o.Quantity) >= 20
ORDER BY Total_Sold DESC;

-- Question 9: Which books have never been ordered but still have inventory?

SELECT
    b.Book_ID,
    b.Title,
    b.Genre,
    b.Stock,
    b.Price,
    (b.Stock * b.Price) AS Inventory_Value
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
WHERE o.Order_ID IS NULL
  AND b.Stock > 0
ORDER BY Inventory_Value DESC;

-- 4.5 Identify Sales and Inventory Opportunities

-- Question 1: Which high-selling books have low stock?

SELECT
    b.Book_ID,
    b.Title,
    b.Genre,
    b.Stock,
    SUM(o.Quantity) AS Total_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Genre,
    b.Stock
HAVING b.Stock <= 10
   AND SUM(o.Quantity) >= 20
ORDER BY Total_Sold DESC;

-- Question 2: Which books have high stock but low sales?

SELECT 
    b.Book_ID,
    b.Title,
    b.Genre,
    b.Stock,
    COALESCE(SUM(o.Quantity), 0) AS Total_Sold,
    (b.Stock * b.Price) AS Inventory_Value
FROM
    Books b
        LEFT JOIN
    Orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title , b.Genre , b.Stock , b.Price
HAVING b.Stock > 50
    AND COALESCE(SUM(o.Quantity), 0) < 5
ORDER BY Inventory_Value DESC;

-- Question 4: Who are the most valuable customers?

SELECT
    c.Customer_ID,
    c.Name,
    c.Country,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Spending,
    SUM(o.Quantity) AS Total_Books_Purchased
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name,
    c.Country
ORDER BY Total_Spending DESC
LIMIT 10;

-- Question 5: Which books have strong demand?

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    b.Genre,
    SUM(o.Quantity) AS Total_Sold,
    COUNT(o.Order_ID) AS Number_Of_Order_Records,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author,
    b.Genre
ORDER BY Total_Sold DESC;

-- Question 6: Which products have never generated sales?

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    b.Genre,
    b.Price,
    b.Stock
FROM Books b
WHERE NOT EXISTS
(
    SELECT 1
    FROM Orders o
    WHERE o.Book_ID = b.Book_ID
);

-- Question 7: Which customers purchase across multiple genres?

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(DISTINCT b.Genre) AS Genre_Count,
    GROUP_CONCAT(DISTINCT b.Genre) AS Genres_Purchased,
    SUM(o.Total_Amount) AS Total_Spending
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
JOIN Books b
    ON o.Book_ID = b.Book_ID
GROUP BY
    c.Customer_ID,
    c.Name
HAVING COUNT(DISTINCT b.Genre) > 1
ORDER BY Genre_Count DESC, Total_Spending DESC;

-- Question 8: Which books should management prioritize for replenishment or promotion?

SELECT
    b.Book_ID,
    b.Title,
    b.Genre,
    b.Stock,
    COALESCE(SUM(o.Quantity), 0) AS Total_Sold,
    COALESCE(SUM(o.Total_Amount), 0) AS Total_Revenue,

    CASE

        WHEN b.Stock <= 10
             AND COALESCE(SUM(o.Quantity), 0) >= 20
        THEN 'Replenishment Required'

        WHEN b.Stock > 50
             AND COALESCE(SUM(o.Quantity), 0) < 5
        THEN 'Promotional Attention'

        WHEN COALESCE(SUM(o.Quantity), 0) = 0
        THEN 'No Sales - Review Product'

        ELSE 'Normal'

    END AS Business_Action

FROM Books b

LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID

GROUP BY
    b.Book_ID,
    b.Title,
    b.Genre,
    b.Stock

ORDER BY Total_Revenue DESC;



-- Question 3: Which genres have high sales but limited inventory?







