CREATE TABLE BOOKS(
	BOOK_ID SERIAL PRIMARY KEY,
	TITLE VARCHAR(100),
	AUTHOR VARCHAR(100),
	GENRE VARCHAR(50),
	PUBLISHED_YEAR INT,
	PRICE NUMERIC(10, 2),
	STOCK INT
);

DROP TABLE IF EXISTS CUSTOMERS;
CREATE TABLE CUSTOMERS(
	CUSTOMER_ID SERIAL PRIMARY KEY,
	NAME VARCHAR(100),
	EMAIL VARCHAR(15),
	PHONE VARCHAR(50),
	CITY VARCHAR(50),
	COUNTRY VARCHAR(150)
);
DROP TABLE IF EXISTS ORDERS;
CREATE TABLE ORDERS(
	ORDER_ID SERIAL PRIMARY KEY,
	CUSTOMER_ID INT REFERENCES CUSTOMERS(CUSTOMER_ID),
	BOOK_ID INT REFERENCES BOOKS(BOOK_ID),
	ORDER_DATE DATE,
	QUANTITY INT,
	TOTAL_AMOUNT NUMERIC(10, 2)
);
SELECT *FROM BOOKS;
SELECT *FROM CUSTOMERS;
SELECT *FROM ORDERS;

COPY BOOKS(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'D:\sqlcodes\Books.csv'
DELIMITER ','
CSV HEADER;

ALTER TABLE CUSTOMERS
ALTER COLUMN EMAIL TYPE VARCHAR(100);
COPY CUSTOMERS(Customer_ID, Name, Email, Phone, City, Country)
FROM 'D:\sqlcodes\Customers.csv'
DELIMITER ','
CSV HEADER;

COPY ORDERS(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'D:\sqlcodes\Orders.csv'
DELIMITER ','
CSV HEADER;

-- 1) Retrieve all books in the "Fiction" genre:
SELECT * FROM BOOKS WHERE GENRE = 'Fiction';

-- 2) Find books published after the year 1950:
SELECT * FROM BOOKS WHERE PUBLISHED_YEAR>1950;

-- 3) List all customers from the Canada:
SELECT * FROM CUSTOMERS WHERE COUNTRY = 'Canada';

--4) Show orders placed in November 2023:
SELECT * FROM ORDERS WHERE ORDER_DATE BETWEEN '2023-11-01' AND '2023-11-30';

--5) Retrieve the total stock of books available:
SELECT SUM(STOCK) AS TOTAL_STOCK FROM BOOKS;

--6) Find the details of the most expensive book:
SELECT * FROM BOOKS ORDER BY PRICE DESC LIMIT 1;

--7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM ORDERS WHERE QUANTITY > 1;

--8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM ORDERS WHERE TOTAL_AMOUNT > 20;

--9) List all genres available in the Books table:
SELECT DISTINCT GENRE FROM BOOKS;

--10) Find the book with the lowest stocK:
SELECT * FROM BOOKS ORDER BY STOCK;

--11) Calculate the total revenue generated from all orders
SELECT SUM(TOTAL_AMOUNT) AS REVENUE FROM ORDERS;

--Advance Queries
--1) Retrieve the total number of books sold for each genre
SELECT B.GENRE, SUM(O.QUANTITY) AS TOTAL_NUMBER FROM ORDERS O JOIN BOOKS B ON O.BOOK_ID = B.BOOK_ID
GROUP BY B.GENRE;

--2) Find the average price of books in the "Fantasy" genre
SELECT AVG(PRICE) AS AVG_PRICE FROM BOOKS WHERE GENRE = 'Fantasy';

--3) List customers who have placed at least 2 orders
SELECT CUSTOMER_ID, COUNT(ORDER_ID) AS TOTAL_ORDER FROM ORDERS 
GROUP BY CUSTOMER_ID
HAVING COUNT(ORDER_ID) >=2;

--4) Find the most frequently ordered booK
SELECT o.Book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT * FROM books
WHERE genre ='Fantasy'
ORDER BY price DESC LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:

SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.Author;

-- 7) List the cities where customers who spent over $30 are located:

SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount > 30;

-- 8) Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent Desc LIMIT 1;


--9) Calculate the stock remaining after fulfilling all orders:

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;