 USE onllinebookstore_db;
 
 
 
 -- Find the top 3 genres generating highest revenue.
 select Genre , SUM(Total_Amount) as revenue
 from books b
 join orders o on b.book_ID = o.book_ID
 group by Genre
 order by revenue desc
 limit 5;
 
 
 
-- Retrieve the book that has generated the highest total sales.
SELECT b.Title, SUM(o.Total_Amount) AS total_sale
FROM books b
JOIN orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Title
ORDER BY total_sale DESC
LIMIT 1;




-- Find books that have never been ordered.

SELECT b.Title
FROM books b
LEFT JOIN orders o ON b.Book_ID = o.Book_ID
WHERE o.Book_ID IS NULL;





SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;



-- Find the average order value for each genre.

select Genre , AVG(Total_Amount) as avg_value
from books b
join orders o on b.Book_ID = o.Book_ID
group by Genre 
limit 5;

-- Retrieve top 5 customers who spent the most money.
select  customer_ID,round(sum(Total_Amount),2) as money_spent
from books b
join orders o on b.Book_ID = o.Book_ID 
group by customer_ID 
order by money_spent desc
limit 5;

-- Retrieve top 5 customers who spent the most money.
SELECT customer_ID, SUM(Total_Amount) AS money_spent
FROM orders
GROUP BY customer_ID
ORDER BY money_spent DESC
LIMIT 5;


-- Find the genre with the highest number of books sold (by quantity, not revenue).
select Genre , SUM(Quantity)  as total_sold
from books b
join orders o on b.Book_ID  = o.Book_ID
group by Genre
order by total_sold desc
limit 1;



-- Get books whose total sales are greater than the average sales of all books.
SELECT b.Title, SUM(o.Total_Amount) AS total_sales
FROM books b
JOIN orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Title
HAVING SUM(o.Total_Amount) > (
    SELECT AVG(Total_Amount)
    FROM orders
);
 



-- Find customers who placed more than 2 orders.
SELECT c.Customer_ID, c.Name, COUNT(o.Order_ID) AS total_orders
FROM customers c
JOIN orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
HAVING COUNT(o.Order_ID) > 2;









-- Retrieve the most popular book (highest quantity sold
SELECT b.Title, SUM(o.Quantity) AS total_sold
FROM books b
JOIN orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Title
ORDER BY total_sold DESC
LIMIT 1;