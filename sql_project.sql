DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
Book_id SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
Customer_id SERIAL PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders(
Order_id SERIAL PRIMARY KEY,
Customer_id INT REFERENCES Customers(Customer_id),
Book_id INT REFERENCES Books(Book_id),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


--Import Data into Books Table
COPY Books(Book_id,Title, Author,Genre,Published_Year,Price,Stock)
FROM 'C:\Users\Admin\OneDrive\Desktop\Books.csv'

CSV HEADER;

--Import Data into Customers Table
COPY Customers(Customer_id,Name,Email,Phone,City,Country)
FROM 'C:\Users\Admin\OneDrive\Desktop\Customers.csv'
DELIMITER','
CSV HEADER;

--Import Data into Orders Table
COPY Orders(Order_id,Customer_id,Book_id,Order_Date,Quantity,Total_Amount)
FROM 'C:\Users\Admin\OneDrive\Desktop\Orders.csv'
DELIMITER','
CSV HEADER;

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--01   Retrive all the books in the "Fiction" genre;
SELECT * FROM Books
WHERE Genre ='Fiction';
--02 Find books published after the year 1950;
SELECT * FROM Books
WHERE published_Year>1950;
--03 List all the customers from the Canada;
SELECT * FROM Customers
WHERE country='Canada';
--04 Show orders placed in November 2023;
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';
--05 Retrive the total stock of the books available;
SELECT SUM(stock) AS Total_stock
FROM Books;
--06 Find the details of the most expensive book;
SELECT * FROM Books ORDER BY price DESC LIMIT 1;
--07 Show all customers who orderd more than 1 quantity of the books;
SELECT * FROM orders
WHERE quantity>1;
--08 Retrive all orders where the total amount exceeds $20;
SELECT * FROM orders
WHERE total_amount >20;
--09 List all genre available in the books table;
SELECT DISTINCT genre FROM Books;
--10 Find the books with the lowest stock;
SELECT * FROM books ORDER BY stock ASC LIMIT 1;
--11 Calculate the total revenu generated from all orders;
SELECT SUM(total_amount) FROM orders;

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
--                    Advance Questions :

--01 Retrive the 1(total number of books sold) for each 2(genre);
SELECT b.Genre, SUM(o.Quantity) AS total_book_sold
FROM Orders o
JOIN Books b ON  o.book_id =b.book_id
GROUP BY b.Genre;
--02 Find the average price of the books in the 'Fantasy' genre;
SELECT AVG(price) FROM Books
WHERE genre='Fantasy';
--03 List customers who have placed at least 2 orders;
SELECT o.customer_id,c.name, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY o.customer_id,c.name
HAVING COUNT(o.order_id) >=2;
--04 Find the most Frequently order book;
SELECT o.book_id,b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON b.book_id = o.book_id
GROUP BY o.book_id,b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;
--05 Show the top 3 most expensive books of 'Fantasy' Genre;
SELECT * FROM Books
WHERE genre='Fantasy' ORDER BY price DESC LIMIT 3;
--06 Retrive the total quantity of books sold by each author;
SELECT b.author,SUM(o.quantity) AS total_book_sold
FROM books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.author;
--07 List the cities where customers who spent over $30 are located;
SELECT DISTINCT(c.city), total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount >300;
--08 Find the customers who spent the most on the orders;
SELECT c.customer_id,c.name,SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id,c.name
ORDER BY total_spent DESC;
--09 Calculate the stock remaining after fulfilling all orders;
SELECT b.book_id,b.title,b.stock,COALESCE(SUM(o.quantity),0) AS Order_quantity,
       b.stock - COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;












