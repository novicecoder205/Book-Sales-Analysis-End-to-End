CREATE DATABASE book_sales;
USE book_sales;
SHOW DATABASES;

USE book_sales;
SHOW TABLES;
DESCRIBE books;


USE book_sales;
-- Top 10 authors by gross sales
SELECT
    Author,
    SUM(`gross sales`) AS Total_Gross_Sales
FROM books
GROUP BY Author
ORDER BY Total_Gross_Sales DESC
LIMIT 10;

-- Top 10 best-selling books:
SELECT
    `Book Name`,
    SUM(`units sold`) AS Total_Units_Sold
FROM books
GROUP BY `Book Name`
ORDER BY Total_Units_Sold DESC
LIMIT 10;

-- Best-selling publishing years.
SELECT
    `Publishing Year`,
    SUM(`units sold`) AS Total_Units_Sold
FROM books
GROUP BY `Publishing Year`
ORDER BY Total_Units_Sold DESC
LIMIT 5;

-- Authors with high sales but relatively low revenue
SELECT
    Author,
    SUM(`units sold`) AS Total_Units_Sold,
    SUM(`gross sales`) AS Total_Gross_Sales
FROM books
GROUP BY Author
ORDER BY Total_Units_Sold DESC;

-- Top 10 performing books
SELECT
    `Book Name`,
    SUM(`units sold`) AS Total_Units_Sold
FROM books
GROUP BY `Book Name`
ORDER BY Total_Units_Sold DESC
LIMIT 10;

-- Bottom 10 performing books:
SELECT
    `Book Name`,
    SUM(`units sold`) AS Total_Units_Sold
FROM books
GROUP BY `Book Name`
ORDER BY Total_Units_Sold ASC
LIMIT 10;

-- Which genres generate the highest gross sales?
SELECT
    genre,
    SUM(`gross sales`) AS Total_Gross_Sales,
    SUM(`units sold`) AS Total_Units_Sold
FROM books
GROUP BY genre
ORDER BY Total_Gross_Sales DESC;

-- Which publishers generate the highest publisher revenue?
SELECT
    Publisher,
    SUM(`publisher revenue`) AS Total_Publisher_Revenue
FROM books
GROUP BY Publisher
ORDER BY Total_Publisher_Revenue DESC
LIMIT 10;

-- Which authors have the highest average book prices?
SELECT
    Author,
    ROUND(AVG(`sale price`), 2) AS Average_Book_Price
FROM books
GROUP BY Author
ORDER BY Average_Book_Price DESC
LIMIT 10;

-- Which publishers generate the highest publisher revenue?
SELECT
    Publisher,
    SUM(`publisher revenue`) AS Total_Publisher_Revenue
FROM books
GROUP BY Publisher
ORDER BY Total_Publisher_Revenue DESC
LIMIT 10;

-- Finish.