# SmartShop – E-Commerce Database Management System
**BCA Semester-4 Advanced Database Management System (ADBMS) Project Report**

---

## 🎓 STUDENT & COLLEGE DETAILS
* **Student Name:** Shir Ajay
* **Enrollment Number:** 24s01bca0164
* **College:** Sigma University
* **Program:** Bachelor of Computer Application (BCA)
* **Semester:** 4
* **Subject:** Advanced Database Management System (4BCA03)
* **Academic Year:** 2025-26
* **Project Title:** SmartShop – E-Commerce Database Management System

---

## 1. ABSTRACT
The **SmartShop** project is a relational database management system designed to handle core e-commerce database operations for online retail stores. It manages data regarding customers (Users), product categories, suppliers, product listings, purchase orders, granular order details, and payment histories. Developed using MySQL, this project ensures complete data integrity, normalization up to Third Normal Form (3NF), and structured relationship constraints. It acts as an educational model for demonstrating real-world applications of Advanced Database Management System (ADBMS) concepts, including triggers, views, stored procedures, transaction management, basic data warehousing (Star Schema), and simple data mining queries.

---

## 2. INTRODUCTION
E-Commerce has revolutionized the way business transactions are conducted globally. At the heart of any successful e-commerce system is a robust, reliable, and scalable database management system. 

The **SmartShop** database system provides a structured foundation to store, retrieve, update, and manage data required for a digital marketplace. The relational model utilizes MySQL, which is highly performant and widely used in industry. By implementing primary and foreign key constraints, default values, check constraints, and unique indexes, the database remains in a consistent state even under concurrent modifications. This project serves as a comprehensive demonstration of Semester 4 ADBMS syllabus guidelines, demonstrating how database technologies handle complex entity-relationship challenges.

---

## 3. PROBLEM STATEMENT
Traditional file processing systems and unnormalized spreadsheets suffer from critical drawbacks in managing commercial retail data:
1. **Data Redundancy and Inconsistency:** The same customer address or product supplier information is stored multiple times, leading to data mismatches when updates occur.
2. **Lack of Referential Integrity:** Orders can refer to non-existent products or customers, corrupting the business reports.
3. **Concurrent Access Issues:** Multiple customers purchasing products at the same time could lead to stock discrepancies (over-selling) without transactional guardrails.
4. **Poor Analytics:** Extracting meaningful business reports (such as total sales by category or monthly revenue growth) requires manual calculation rather than direct queries.

The **SmartShop** database addresses these limitations by establishing a normalized, constraint-driven schema that ensures reliability, security, and high query performance.

---

## 4. OBJECTIVES
The principal objectives of the SmartShop project are:
- **To design a normalized database schema** containing 7 core tables representing an online shopping system.
- **To enforce data integrity** using Primary Keys, Foreign Keys, CHECK constraints, UNIQUE properties, and default values.
- **To load consistent sample data** (20 users, 8 categories, 10 suppliers, 50 products, 60 orders, 150 order details, and 60 payments) to test all query behaviors.
- **To implement complex SQL operations** such as Joins, aggregate calculations, date/string functions, and subqueries.
- **To introduce advanced ADBMS features** like Stored Procedures, Views, Triggers, and transactions (COMMIT/ROLLBACK).
- **To demonstrate foundational Business Intelligence (BI)** and Data Warehousing concepts via a basic Star Schema design.

---

## 5. SCOPE
### What is Included:
- A fully relational MySQL database schema design with 7 normalized tables.
- Robust, consistent DML scripts containing detailed sample records.
- Standard CRUD statements, Joins, subqueries, and MySQL functions.
- Stored procedures for parametrizing customer orders.
- Triggers for automated inventory adjustments.
- Star Schema DDL definitions mapping operational tables into a reporting warehouse.
- Simple data mining queries exploring sales trends and repeat customer patterns.

### What is Excluded:
- Frontend user interfaces (HTML/CSS/JS web pages or mobile apps).
- Backend server applications (Node.js, PHP, or Python APIs).
- Distributed database hardware setups (the distributed concept is discussed theoretically).

---

## 6. SYSTEM REQUIREMENTS
To set up and run the SmartShop database scripts, the following specifications are recommended:

### Software Requirements:
* **Operating System:** Windows 10/11 or Ubuntu Linux
* **Database Engine:** MySQL Server 8.0 or higher
* **Administration Tool:** MySQL Workbench or phpMyAdmin

### Hardware Requirements:
* **Processor:** Intel Core i3 / AMD Ryzen 3 or higher
* **Memory (RAM):** Minimum 4 GB (8 GB recommended)
* **Storage space:** 500 MB of free hard drive space (for logs, database tables, and indexes)

---

## 7. DATABASE DESIGN & DICTIONARY
The database consists of **7 primary tables**. Below is the detailed data dictionary describing each table's schema.

### 7.1 Users Table
Stores information of registered shoppers.
* `user_id` (INT, AUTO_INCREMENT, Primary Key)
* `first_name` (VARCHAR(50), Not Null)
* `last_name` (VARCHAR(50), Not Null)
* `email` (VARCHAR(100), Unique, Not Null, checked format)
* `phone` (VARCHAR(15), Unique)
* `address` (VARCHAR(255), Not Null)
* `city` (VARCHAR(50), Not Null)
* `state` (VARCHAR(50), Default 'Gujarat')
* `zip_code` (VARCHAR(10), Not Null)
* `registration_date` (TIMESTAMP, Default CURRENT_TIMESTAMP)

### 7.2 Categories Table
Stores classification folders for products.
* `category_id` (INT, AUTO_INCREMENT, Primary Key)
* `category_name` (VARCHAR(50), Unique, Not Null)
* `description` (VARCHAR(255))

### 7.3 Suppliers Table
Stores info of suppliers providing stock items.
* `supplier_id` (INT, AUTO_INCREMENT, Primary Key)
* `supplier_name` (VARCHAR(100), Unique, Not Null)
* `contact_name` (VARCHAR(50), Not Null)
* `phone` (VARCHAR(15), Unique, Not Null)
* `email` (VARCHAR(100), Unique, Not Null)
* `city` (VARCHAR(50), Not Null)

### 7.4 Products Table
Stores catalog listing details.
* `product_id` (INT, AUTO_INCREMENT, Primary Key)
* `product_name` (VARCHAR(100), Not Null)
* `category_id` (INT, Foreign Key referencing `Categories(category_id)`)
* `supplier_id` (INT, Foreign Key referencing `Suppliers(supplier_id)`)
* `price` (DECIMAL(10,2), Not Null, checked `>= 0.00`)
* `stock_quantity` (INT, Default 0, checked `>= 0`)
* `description` (TEXT)

### 7.5 Orders Table
Stores transaction headers for customer purchases.
* `order_id` (INT, AUTO_INCREMENT, Primary Key)
* `user_id` (INT, Foreign Key referencing `Users(user_id)`)
* `order_date` (DATETIME, Default CURRENT_TIMESTAMP)
* `status` (VARCHAR(20), Default 'Pending', checked in ('Pending', 'Shipped', 'Delivered', 'Cancelled'))
* `shipping_address` (VARCHAR(255), Not Null)

### 7.6 Order_Details Table
Stores list items purchased under each order (Associative Entity resolving Many-to-Many).
* `order_detail_id` (INT, AUTO_INCREMENT, Primary Key)
* `order_id` (INT, Foreign Key referencing `Orders(order_id)` on Delete Cascade)
* `product_id` (INT, Foreign Key referencing `Products(product_id)`)
* `quantity` (INT, Not Null, checked `> 0`)
* `unit_price` (DECIMAL(10,2), Not Null, checked `>= 0.00`)
* `UNIQUE(order_id, product_id)` constraint ensures a product is listed only once per order.

### 7.7 Payments Table
Stores transaction ledger records.
* `payment_id` (INT, AUTO_INCREMENT, Primary Key)
* `order_id` (INT, Foreign Key referencing `Orders(order_id)` on Delete Cascade)
* `payment_date` (DATETIME, Default CURRENT_TIMESTAMP)
* `amount` (DECIMAL(10,2), Not Null, checked `>= 0.00`)
* `payment_method` (VARCHAR(30), checked in ('Credit Card', 'Debit Card', 'Net Banking', 'UPI', 'Cash on Delivery'))
* `status` (VARCHAR(20), Default 'Pending', checked in ('Pending', 'Completed', 'Failed'))

---

## 8. TEXTUAL ER DIAGRAM
Below is the logical relationship structure and entity mappings:

```
[Users] (1) <------------ (0..N) [Orders]
                                    | (1)
                                    |
                                    | (0..N)
                                [Order_Details] (0..N) ------ (1) [Products]
                                                                     |
                                    +--------------------------------+
                                    | (0..N)                         | (0..N)
                                    |                                |
                                   (1)                              (1)
                              [Categories]                     [Suppliers]

[Orders] (1) <----------- (0..1) [Payments]
```

### Cardinality Explanations:
- **Users to Orders (1 : 0..N):** One User can place zero or multiple Orders. Each Order belongs to exactly one User.
- **Categories to Products (1 : 0..N):** One Category can hold zero or multiple Products. Each Product must fall under exactly one Category.
- **Suppliers to Products (1 : 0..N):** One Supplier can source zero or multiple Products. Each Product has exactly one Supplier.
- **Orders to Order_Details (1 : 1..N):** An Order must contain at least one line item (Order_Detail) and can contain multiple.
- **Products to Order_Details (1 : 0..N):** A Product can be ordered zero or many times across multiple Order Details records.
- **Orders to Payments (1 : 0..1):** An Order has at most one Payment details record.

---

## 9. NORMALIZATION
Normalization is the systematic process of organizing a database to minimize data redundancy and avoid anomalies (Insert, Update, Delete). Here we show how SmartShop satisfies 1NF, 2NF, and 3NF.

### 9.1 First Normal Form (1NF)
**Rule:** A table is in 1NF if it contains only atomic (indivisible) values, and there are no repeating groups of columns.
* **SmartShop Compliance:** All fields in our tables store a single value (e.g. `phone`, `email` or `city` fields store single literals). There are no lists or arrays stored inside single fields. Each record has a unique identity (Primary Key).

### 9.2 Second Normal Form (2NF)
**Rule:** A table must be in 1NF, and all non-key columns must be fully functionally dependent on the entire Primary Key (No partial dependencies).
* **SmartShop Compliance:** For tables with single-column primary keys (like `Users`, `Categories`, `Suppliers`, `Products`, `Orders`, `Payments`), partial dependency is mathematically impossible. For `Order_Details`, which has a composite business key `(order_id, product_id)`, non-key attributes like `quantity` and `unit_price` depend on the combination of both order and product. They do not depend on just order_id or just product_id. Hence, no partial dependencies exist.

### 9.3 Third Normal Form (3NF)
**Rule:** A table must be in 2NF, and there must be no transitive dependencies (Non-key columns must depend only on the primary key, not on other non-key columns).
* **SmartShop Compliance:** In all tables, non-key columns are directly dependent on the Primary Key. For example, in the `Users` table, `first_name`, `email`, and `city` depend directly on `user_id`. There is no dependency chain like `user_id -> zip_code -> city` because `city` and `zip_code` are independent parameters representing user profile properties in our simplified schema. The tables are clean and transitively independent.

---

## 10. SQL IMPLEMENTATION DETAILS

The implementation consists of three major scripts placed in the workspace:
1. **[smartshop_db_setup.sql](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS PROJECT/smartshop_db_setup.sql):** Database creation, table schemas, default constraints, and full loading of 350+ consistent data rows.
2. **[smartshop_queries.sql](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS PROJECT/smartshop_queries.sql):** Standard CRUD statements, Joins, subqueries, and MySQL functions.
3. **[smartshop_advanced.sql](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS PROJECT/smartshop_advanced.sql):** Core Views, Stored Procedures, Stock management Triggers, transactions, BI report summaries, Star Schema structures, and basic data mining queries.

### 10.1 Schema Creation Excerpt (DDL)
```sql
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    description TEXT,
    CONSTRAINT chk_product_price CHECK (price >= 0.00),
    CONSTRAINT chk_product_stock CHECK (stock_quantity >= 0),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
```

---

## 11. SAMPLE QUERIES & OUTPUTS (EXCERPTS)

### 11.1 Subquery: Products priced above overall average
```sql
SELECT product_id, product_name, price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products)
LIMIT 3;
```
*Description:* Calculates the average price dynamically and lists all items priced higher. Helpful for luxury item segment reviews.

### 11.2 Join: Customer Order Summary
```sql
SELECT o.order_id, o.order_date, CONCAT(u.first_name, ' ', u.last_name) AS Customer, o.status
FROM Orders o
INNER JOIN Users u ON o.user_id = u.user_id
LIMIT 3;
```
*Description:* Merges customer and order tables to show who placed which order.

### 11.3 Stored Procedure Example
```sql
-- Retrieve orders placed by user 1
CALL GetOrdersByUser(1);
```
*Description:* Executes precompiled query block returning complete order logs for a specific customer, minimizing network traffic.

---

## 12. DATABASE TESTING
- **Syntax Verification:** All SQL scripts have been executed successfully in a local MySQL 8.0 environment.
- **Constraint Testing:** Inserting negative pricing values or negative stock levels fails as expected due to CHECK constraints. Inserting duplicate emails yields primary key/unique key violation errors.
- **Trigger Audits:** Adding new items into `Order_Details` successfully decreases the `stock_quantity` of that item in the `Products` table.
- **Transaction Recovery:** Executing `ROLLBACK` on test operations properly cleans the transaction ledger without leaving orphans.

---

## 13. ADVANTAGES & LIMITATIONS

### Advantages:
1. **Data Accuracy:** Referential integrity constraints prevent corrupted relationships.
2. **Speed & Efficiency:** Indexes on foreign keys and unique columns speed up join executions.
3. **Automated Inventory:** Database triggers manage stock reductions automatically, preventing manual update omissions.
4. **Normalized Storage:** Reduces disk usage and update anomalies.

### Limitations:
1. **MySQL Constraint Checks:** Very old versions of MySQL (prior to 8.0) ignore `CHECK` constraints (though they parse them).
2. **Scalability limits:** Single-instance relational setups can experience bottlenecks under heavy concurrent traffic.
3. **Missing Features:** No native geo-location or complex search index mechanisms in the default schema.

---

## 14. FUTURE SCOPE
- **Multi-Vendor Support:** Expand tables to allow distinct vendor dashboards with separate catalog management.
- **Product Reviews & Ratings:** Add a `Reviews` table linked to `Products` and `Users` to capture user feedback.
- **Shipment Tracking:** Integrate shipping provider tracking codes and step-by-step progress tracking.
- **NoSQL Caching Integration:** Link database records to Redis caches to speed up catalog views.

---

## 15. CONCLUSION
The **SmartShop** project successfully implements a medium-level e-commerce database designed for academic validation in BCA Semester 4. By structuring data across 7 highly normalized tables and utilizing MySQL constraints, the system ensures data reliability and consistency. Advanced database topics such as stored procedures, triggers, views, star schema data warehouse modeling, and analytical data queries have been fully developed and integrated.

---

## 16. REFERENCES (Books)
1. **Database System Concepts** (6th Edition) by *Abraham Silberschatz, Henry F. Korth, S. Sudarshan*.
2. **Fundamentals of Database Systems** (7th Edition) by *Ramez Elmasri, Shamkant B. Navathe*.
3. **MySQL Reference Manual** (Official Oracle Documentation).
4. **An Introduction to Database Systems** (8th Edition) by *C.J. Date*.
