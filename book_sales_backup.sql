CREATE DATABASE book_sales;
USE book_sales;
SHOW DATABASES;

USE book_sales;
SHOW TABLES;
DESCRIBE books;

-- Top 10 authors by gross sales
USE book_sales;

SELECT
    Author,
    SUM(`gross sales`) AS Total_Gross_Sales
FROM books
GROUP BY Author
ORDER BY Total_Gross_Sales DESC
LIMIT 10;