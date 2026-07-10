# SmartShop Database Setup Guide

Welcome to the **SmartShop** database setup guide. Follow these step-by-step instructions to set up, load, and test the database in **MySQL Workbench**.

---

## 📋 Step 1: Install MySQL Server & Workbench
Ensure you have MySQL Server 8.0+ and MySQL Workbench installed on your local computer. 
- Download Link: [MySQL Installer](https://dev.mysql.com/downloads/installer/)

---

## ⚡ Step 2: Database Initialization (In Order)

You must run the database scripts in the correct order to respect table relationships and foreign key dependencies:

### 1. Initialize Schema Database
- Open MySQL Workbench.
- Go to `File` -> `Open SQL Script...`
- Select **`Database_Scripts/01_Create_Database.sql`** and execute it (click the ⚡ icon).
- This creates the database schema named `SmartShop`.

### 2. Create the Tables
- Select `File` -> `Open SQL Script...`
- Choose **`Database_Scripts/02_Create_Tables.sql`** and execute it.
- This creates the 7 relational tables with constraints (Primary Keys, Foreign Keys, Checks, Defaults).

### 3. Load Sample Data
- Select `File` -> `Open SQL Script...`
- Choose **`Database_Scripts/03_Insert_Data.sql`** and execute it.
- This populates the tables with 350+ entries (Categories, Suppliers, Users, Products, Orders, Order Details, Payments).

---

## 🚀 Step 3: Run Queries & Procedures
Now you can load and run scripts from the **`Database_Scripts/04_Queries/`** folder to test individual features:
- Run `01_CRUD.sql` to execute inserts and modifications.
- Run `02_Joins.sql` to verify table linkages.
- Run `05_Views.sql` to create data representations, then query them.
- Run `06_Stored_Procedures.sql` to declare and execute the stored procedures.
- Run `07_Triggers.sql` to create trigger operations.
