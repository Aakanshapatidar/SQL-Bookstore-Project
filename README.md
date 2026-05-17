# 📚 Bookstore Management System (SQL Project)

## 🌟 About This Project

This project is a simple and practical **Bookstore Management System** created using **PostgreSQL**.
The main purpose of this project is to understand how databases work in real-world applications.

While building this project, I learned:

* How to create tables in SQL
* How to connect tables using foreign keys
* How to import CSV files into PostgreSQL
* How to manage customer, book, and order data
* How relational databases work

This project helped me improve my SQL and database management skills through hands-on practice.

---

# 🛠 Technologies Used

* PostgreSQL
* SQL
* pgAdmin
* CSV Files

---

# 📂 Database Tables

## 1️⃣ CUSTOMERS

This table stores customer information.

### Columns:

* Customer_ID
* Name
* Email
* Phone
* City
* Country

---

## 2️⃣ BOOKS

This table stores details about books available in the bookstore.

### Columns:

* Book_ID
* Title
* Author
* Genre
* Published_Year
* Price
* Stock

---

## 3️⃣ ORDERS

This table stores order details placed by customers.

### Columns:

* Order_ID
* Customer_ID
* Book_ID
* Order_Date
* Quantity
* Total_Amount

---

# 🔗 Relationships Between Tables

* `CUSTOMER_ID` in the ORDERS table references the CUSTOMERS table.
* `BOOK_ID` in the ORDERS table references the BOOKS table.

These relationships help maintain data accuracy and avoid invalid records.

---

# 📥 Importing CSV Files

Data was imported into PostgreSQL using the COPY command.

Example:

```sql
COPY BOOKS(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'D:/sqlcodes/Books.csv'
DELIMITER ','
CSV HEADER;
```

---

# ✨ Project Features

✔ Manage customer records
✔ Store and manage books information
✔ Track customer orders
✔ Use primary and foreign key relationships
✔ Import bulk data using CSV files
✔ Practice real-world SQL operations

---

# ▶️ Steps to Run the Project

1. Open pgAdmin
2. Create a new database
3. Run all CREATE TABLE queries
4. Import CSV files into tables
5. Execute SQL queries for testing

---


# 👩‍💻 Developed By

**Aakansha Patidar**

---

# ⭐ Conclusion

This project was a great learning experience for understanding:

* Database design
* SQL queries
* Foreign key constraints
* Data importing using CSV files
* PostgreSQL database management

It also improved my practical knowledge of relational databases and SQL operations.
