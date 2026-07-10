# SmartShop – E-Commerce Database Management System

A comprehensive, normalized relational database management system designed for an online retail marketplace. This project fulfills the curriculum requirements for **BCA Semester-4 Advanced Database Management System (ADBMS)**.

---

## 🎓 Student & College Details
* **Student Name:** Shir Ajay
* **Enrollment Number:** 24s01bca0164
* **College:** Sigma University
* **Program:** Bachelor of Computer Application (BCA)
* **Semester:** 4
* **Subject:** Advanced Database Management System (4BCA03)
* **Academic Year:** 2025-26

---

## 📋 Project Overview
The **SmartShop** database model manages standard commercial e-commerce details, providing a transactional, highly integrated operational datastore. It is built strictly for **MySQL (v8.0+)** and does not require a frontend/backend wrapper. 

The schema contains **7 normalized tables** with Primary Keys, Foreign Keys, unique column indexes, and check constraint validations. 

---

## 🛠️ Features
- **Normalized Architecture:** Optimized schema adhering to 3rd Normal Form (3NF).
- **Data Integrity Constraints:** Employs checks for prices, order quantities, status validation, and phone number patterns.
- **Automated Inventory Tracking:** Includes database triggers that auto-decrement product stock whenever new orders are created.
- **Reporting Views:** Includes customer summaries, top-selling products, and monthly sales tracking.
- **Star Schema Data Warehouse:** Features structured Dimensional and Fact modeling schemas with demonstration ETL processes.
- **Comprehensive Datasets:** Loaded with 350+ consistent database records (20 users, 8 categories, 10 suppliers, 50 products, 60 orders, 150 details, and 60 payments).

---

## 📁 Repository Directory Structure
```
SmartShop/
│
├── README.md
├── .gitignore
├── LICENSE
│
├── Database_Scripts/
│   ├── 01_Create_Database.sql         -- Database initialization
│   ├── 02_Create_Tables.sql           -- Schema setup (7 tables) and constraints
│   ├── 03_Insert_Data.sql             -- Populates 350+ rows of sample data
│   │
│   ├── 04_Queries/
│   │   ├── 01_CRUD.sql                 -- Insert, Update, Delete operations
│   │   ├── 02_Joins.sql                -- Inner, Left, Right, Cross, Self Joins
│   │   ├── 03_Subqueries.sql           -- Advanced sub-select queries
│   │   ├── 04_Functions.sql            -- Numeric, Date, String, Aggregate functions
│   │   ├── 05_Views.sql                -- Business Views definitions
│   │   ├── 06_Stored_Procedures.sql    -- Parameterized Stored Procedures
│   │   ├── 07_Triggers.sql             -- Inventory auto-adjust triggers
│   │   ├── 08_Set_Operators.sql        -- UNION, UNION ALL, INTERSECT, EXCEPT emulations
│   │   └── 09_Transactions.sql         -- COMMIT/ROLLBACK transaction logic
│   │
│   └── 05_Reports/
│       ├── 01_BI_Analytics.sql         -- Stored metrics & business reports
│       └── 02_Data_Mining.sql          -- Repeat customers and low-stock insights
│
├── Documentation/
│   ├── Project_Report.md              -- Full academic project report (markdown)
│   ├── ER_Diagram.txt                 -- Textual ER diagram
│   ├── Normalization.txt              -- Explanations of 1NF, 2NF, and 3NF
│   └── Database_Design.txt            -- Tables definition details
│
├── Testing/
│   ├── Test_Cases.sql                 -- Test SQL validations
│   └── Test_Results.txt               -- Expected outputs checklist
│
├── Viva/
│   ├── Viva_Questions.txt             -- 30 Viva questions and answers
│   ├── MCQs.txt                       -- 30 MCQs for course review
│   └── Interview_Questions.txt        -- 10 DB interview questions
│
└── Setup/
    ├── SETUP.md                       -- Step-by-step Setup instructions
    └── Requirements.txt               -- Software specs list
```

---

## ⚡ Setup & Execution Instructions
To setup the project on your local system:
1. Open **MySQL Workbench** and establish a connection.
2. Load and run [01_Create_Database.sql](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS%20PROJECT/Database_Scripts/01_Create_Database.sql) to initialize the `SmartShop` database.
3. Load and run [02_Create_Tables.sql](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS%20PROJECT/Database_Scripts/02_Create_Tables.sql) to establish the structure.
4. Load and run [03_Insert_Data.sql](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS%20PROJECT/Database_Scripts/03_Insert_Data.sql) to load the complete mock dataset.
5. Explore the files in [04_Queries/](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS%20PROJECT/Database_Scripts/04_Queries/) and [05_Reports/](file:///c:/Users/shira/OneDrive/Desktop/ADVANCE%20ADMS%20PROJECT/Database_Scripts/05_Reports/) to test individual ADBMS concepts.

---

## 📝 License
This project is open-source and available under the [MIT License](LICENSE).
