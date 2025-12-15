DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_year INT,
	Price NUMERIC(10,2),
	Stock INT
);
SELECT * FROM Books;

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);
SELECT * FROM Customers;

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Book_ID INT REFERENCES Books(Book_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);
SELECT * FROM Orders;
-- Import data into tables(Imported Directly)

--1) Retrieve all books in the "Fiction" genre:
SELECT * FROM Books
WHERE genre='Fiction';

--2) Find books published after the year 1950:
SELECT * FROM Books
WHERE published_year>1950;

--3) List all customers from the canada:
SELECT * FROM Customers
WHERE country='Canada';

--4) Show orders placed in November 2023:
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5) Retrieve the total stock of books available:
SELECT SUM(stock) AS Total_stock
FROM Books;

--6) Find the details of most expensive books:
SELECT * FROM Books
ORDER BY price DESC LIMIT 1;

--7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE quantity>1 ;

--8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE total_amount>20;

--9) List all genres from Books table:
SELECT DISTINCT genre AS all_genre
FROM Books;

--10)Find the book with the lowest stock:
SELECT * FROM Books
ORDER BY stock ASC LIMIT 1;

--11) Calculated the total revenue generated from all orers:
SELECT SUM(total_amount) AS Total_revenue
FROM Orders;

--Advanced questions :
--1) Retrieve total number of books sold for each genre:
SELECT b.genre, SUM(o.quantity) AS Books_Sold
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.genre;

--2) Find the average price of books in the 'fantasy' genre:
SELECT AVG(price) AS Averaeg_price
FROM Books
WHERE genre='Fantasy';

--3)List customers who have atleast placed 2 orders:
SELECT o.customer_id, c.name,  COUNT(order_id) AS Order_count
FROM Orders o
JOIN customers c on o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(order_id) >=2;

--4) Find the most frequently ordered book:
SELECT o.book_id, b.title, COUNT(order_id) AS Order_count
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY o.Book_id, b.title
ORDER BY Order_count DESC LIMIT 1;

--5)Show the top 3 most expensive books of 'fantasy' genre:
SELECT * FROM Books
WHERE genre='Fantasy' 
ORDER BY price DESC lIMIT 3;

--6) Retreive the total quantity of books sold by each auther:
SELECT b.author, SUM(o.quantity) AS Total_quantity
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.author;

--7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount>300;

--8) Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent DESC LIMIT 1;

--9) Calculate the stocks remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,
		b.stock-COALESCE(SUM(o.quantity),0) AS Remaining_stock
FROM Books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id;
		
		