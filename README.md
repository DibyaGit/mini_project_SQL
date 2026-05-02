# Database Mini-Project

## Overview
Fully executable SQL Server database project designed for a local bookstore. It serves as a practical demonstration of essential relational database concepts, providing a clean T-SQL script that builds, populates, and tests the database from scratch. 

## Key Features
This project successfully implements the following database functionalities:
* **Normalization:** Organizes data into 3rd Normal Form (3NF) across `Authors`, `Books`, and `Sales` tables to eliminate redundancy.
* **CRUD Operations:** Includes statements to Create, Read, Update, and Delete records.
* **Indexing:** Optimizes database search performance on book titles.
* **Views:** Simplifies complex `JOIN` queries into an easily accessible virtual table for active inventory.
* **Functions:** Utilizes user-defined scalar functions for dynamic calculations, such as applying sales discounts.
* **Stored Procedures:** Automates repeatable workflows, like restocking book inventory.
* **Transactions:** Ensures strict data integrity during multi-step processes like point-of-sale checkouts (using `COMMIT` and `ROLLBACK` logic).

## Prerequisites
To run this project, you will need:
* Microsoft SQL Server (Express, Developer, or Standard edition)
* SQL Server Management Studio (SSMS)

## Getting Started
1. **Clone the repository:** Download the `Project.sql` file to your local machine.
2. **Open SSMS:** Connect to your local SQL Server Database Engine.
3. **Load the script:** Open the `.sql` file within a new query window.
4. **Execute:** Press `F5` or click **Execute** on the top toolbar to run the entire script. 
5. **Verify:** The script will automatically drop any existing version of the database, create a fresh instance, populate it with sample data, and output test queries directly to your Results tab.
