CREATE Database onllinebookstore_db;
USE onllinebookstore_db;


-- Retrieve all books from the dataset.
select * from books;


-- Display book title, author, and price.
select title , author ,price from books;


-- Find books with price greater than 30.
select title 
from books
where price > 30;


-- Get all books belonging to 'Fantasy' genre.
select title
from books
where Genre = "Fantasy";



-- Count total number of books.
select  DISTINCT count(title) 
from books;



-- Find average price of books.
select AVG(price)
from books;
 




-- Retrieve the most expensive book.
select title ,price
from books
order by price desc
limit 1 ;




-- Get number of books in each genre.
select  Genre, count(title) 
from books
group by Genre ;


-- Find books published after 2000.
 select title
 from books
 where published_year > 2000;



-- Get top 5 most expensive books.
select title , price 
from books
order by price Desc
limit 5;




-- 📦 ORDERS TABLE
-- Retrieve all orders.
select *from orders;




-- Count total number of orders.

select count(order_ID) from orders;




-- Find total revenue generated from all orders.
select sum(Total_Amount) from orders;




-- Get orders placed after 2023.
select order_ID
from orders
where Order_Date > 2023;


-- Find the order with highest total amount.

select order_ID 
from orders
order by Total_Amount desc
limit 1;


-- 🔗 JOIN + ADVANCED (IMPORTANT 🔥)
-- Get book title along with total quantity sold.
select b.Book_ID , r.Quantity
from books b join orders r;



-- Find total sales (revenue) for each book.
select title, round(sum(Total_Amount),2) as tottal_revenue
from books b 
join orders r ON b.book_ID = r.book_ID
group by r.book_ID ,title;


-- Retrieve top 5 most sold books.
select b.title , o.Quantity
from books b
join orders o ON  b.book_ID = o.book_ID
order by Quantity DESC 
limit 5;


-- Find genre-wise total sales.

SELECT Genre, SUM(Total_Amount) AS sale
FROM books 
JOIN orders ON books.Book_ID = orders.Book_ID
GROUP BY Genre 
ORDER BY sale DESC;


-- Get customers who placed maximum orders

select Name , Quantity
from customers
join orders On customers.customer_ID = orders.customer_ID
order by Quantity DESC
limit 10 ;
 



