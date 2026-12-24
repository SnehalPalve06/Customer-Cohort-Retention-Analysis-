## 📊 Customer Cohort Retention Analysis Using MySQL

## 📌 Project Overview
This project focuses on analyzing customer purchasing behavior and retention patterns using MySQL.

The project involves designing a relational database, performing multi-table SQL queries, analyzing customer spending, calculating monthly active customers, and conducting cohort retention analysis.

The primary objective is to understand how customer engagement changes over time and identify customer retention trends using SQL.

This project was completed as part of my Data Analytics Internship at Arrowstack.

## 🎯 Project Objectives
1. Design and create a relational database using MySQL.
2. Understand relationships between multiple tables.
3. Perform INNER JOIN operations across multiple tables.
4. Calculate total sales by product.
5. Analyze total spending by individual customers.
6. Calculate monthly active customers.
7. Identify customers' first purchase dates.
8. Group customers into monthly cohorts.
9. Analyze monthly customer activity.
10. Calculate cohort retention percentages.
11. Create a cohort retention matrix to understand customer retention trends.
    
## 🛠️ Tools & Technologies
- Database: MySQL
- Query Language: SQL
- Database Management Tool: MySQL Workbench
- Concepts Used: Joins, Aggregate Functions, GROUP BY, ORDER BY, Common Table Expressions (CTEs), Date Functions, CASE Statements, and Cohort Analysis.

## 🗂️ Database Structure
- The project uses a relational database named cohort_analysis consisting of three tables.

### 1. Customers Table
- Stores customer information.

## Column	                                         ## Description
- customer_id	                                      - Unique customer identifier
- customer_name                                     -  Name of the customer
- signup_date	                                      -   Customer registration date

## 2. Orders Table
- Stores customer order information.

## Column	                                        ## Description
- order_id	                                      - Unique order identifier
- customer_id	                                    - Customer reference
- order_date	                                    -   Date of order

## 3. Order_Items Table
- Stores product details for each order.

## Column	                                        ## Description
- item_id	                                        - Unique item identifier
- order_id	                                      - Order reference
- product_name	                                  -  Name of the product
- quantity	                                      -  Number of units purchased
- price	Price                                     -  per unit

## Database Relationships
- One customer can place multiple orders.
- One order can contain multiple order items.
- The customer_id column connects customers and orders.
- The order_id column connects orders and order_items.

## 📂 Project Tasks & SQL Analysis
### Task 1: Database Creation
Created a database named cohort_analysis and designed three relational tables:
- customers
- orders
- order_items
Used PRIMARY KEY and FOREIGN KEY constraints to establish relationships between tables.

## Task 2: Data Insertion
Inserted sample data into all three tables.
The dataset includes:
- 10 customers
- 18 orders
- 18 order items

## Task 3: Retrieve Customer Order Details
- Used INNER JOIN to combine customer and order information.

### Business Objective: Understand customer purchasing history and identify which customers placed orders.

## Task 4: Multi-Table Joins
Joined all three tables using INNER JOIN.
Tables Used:
- customers
- orders
- order_items
## Business Objective: Retrieve complete transaction details, including customer names, order dates, product names, quantities, and prices.

## Task 5: Total Sales by Product
Used SUM(), GROUP BY, and ORDER BY to calculate product-wise sales.
### Formula: Total Sales = Quantity × Price
## Business Objective: Identify the products generating the highest revenue.

## Task 6: Total Spending by Customers
Calculated total spending for each customer by joining all three tables.
## Business Objective: Identify high-value customers and understand customer purchasing contributions.

## Task 7: Monthly Active Customers
Used YEAR(), MONTH(), COUNT(DISTINCT), and GROUP BY to calculate the number of unique purchasing customers each month.
## Business Objective: Monitor monthly customer engagement and purchasing activity.

## Task 8: Customer First Purchase Analysis
Used MIN(order_date) and GROUP BY to identify the first purchase date for every customer.
## Business Objective: Determine when each customer first became a purchasing customer.

## Task 9: Customer Cohort Identification
Used a Common Table Expression (CTE) to identify each customer's first purchase month.
Customers were grouped into cohorts based on their first purchase month.
## Business Objective: Group customers according to their acquisition period for retention analysis.

## Task 10: Monthly Customer Activity
Combined first purchase information with order history to identify customer activity across different months.
Used DISTINCT to avoid duplicate customer-month records.
## Business Objective: Understand whether customers continue purchasing after their initial purchase month.

## Task 11: Cohort Retention Percentage
Calculated customer retention percentages by comparing retained customers in each activity month against the original cohort size.

## Formula:
Retention Rate = (Retained Customers / Total Cohort Customers) × 100

Used:
- CTEs
- COUNT(DISTINCT)
- YEAR()
- MONTH()
- DATE_FORMAT()
- ROUND()
- INNER JOIN
## Business Objective: Measure customer retention and understand how customer engagement changes over time.

## Task 12: Cohort Retention Matrix
Created a cohort retention matrix using conditional aggregation and CASE statements.
The matrix displays customer retention percentages for:
- Month 0
- Month 1
- Month 2
- Month 3
## Business Objective: Compare retention trends across different customer cohorts and identify changes in customer engagement over time.

## 📈 Key Business Insights
Based on the sample dataset:
### 1. January Cohort: 
The January cohort contains 3 customers. All 3 purchased in January, 2 returned in February, and all 3 purchased again in March and April.
### 2. February Cohort:
The February cohort contains 3 customers. All 3 purchased in February, 1 returned in March, and 1 returned in April.
### 3. March Cohort: 
The March cohort contains 4 customers. All 4 made their first purchase in March, and 1 returned in April.
## 4. Customer Retention: 
The January cohort demonstrates stronger repeat purchasing behavior compared with the February and March cohorts in the available dataset.
## 5.Business Opportunity:
Businesses can investigate why some customer cohorts have lower repeat purchasing activity and develop targeted customer engagement strategies.

## 🧠 SQL Concepts Practiced
## SQL Concept	                 ## Application
- CREATE DATABASE	               - Database creation
- CREATE TABLE	                 - Table design
- PRIMARY KEY	                   - Unique record identification
- FOREIGN KEY	                   - Table relationships
- INSERT                         -  INTO	Data insertion
- SELECT	                       -  Data retrieval
- INNER JOIN	                   -  Combining multiple tables
- SUM()	                         -  Sales and spending calculations
- COUNT(DISTINCT)	               -  Unique customer counting
- GROUP BY	                     -  Aggregated analysis
- ORDER BY	                     -  Sorting results
- MIN()	                         -  First purchase identification
- CTE	                           -  Organizing complex queries
- DATE_FORMAT()	                 -  Cohort month identification
- YEAR() and MONTH()	           -  Date calculations
- CASE WHEN	                     - Conditional aggregation
- ROUND()	                       -  Retention percentage formatting

## 📁 Repository Structure

## sql-cohort-retention-analysis/
│
├── README.md
│
├── cohort_retention_analysis.sql
│
├── data/
│   ├── customers.xlsx
│   ├── orders.xlsx
│   ├── order_items.xlsx
│   ├── product_sales_analysis.xlsx
│   ├── customer_spending_analysis.xlsx
│   └── cohort_retention_analysis.xlsx
│
└── screenshots/
    └── cohort_retention_analysis.png

## ▶️ How to Run This Project
1. Install MySQL Server and MySQL Workbench.
2. Download or clone this GitHub repository.
3. Open MySQL Workbench.
4. Open cohort_retention_analysis.sql.
5. Execute the SQL script in the correct order.
6. Review the query outputs.
7. Explore the exported Excel files in the data folder.
###  Note: 
If the database and tables already exist, do not execute the CREATE and INSERT statements again without resetting the database. You can execute individual SELECT and analysis queries to review the results.

## 📌 Project Outcome
Through this project, I gained practical experience in relational database management, SQL querying, multi-table joins, customer analytics, and cohort retention analysis.

I learned how to transform transactional data into meaningful business insights using MySQL.

This project strengthened my SQL skills and understanding of real-world data analytics applications.

## 👨‍💻 Author
### Role: Data Analytics Intern
### Organization: Arrowstack
### Project: Customer Cohort Retention Analysis Using MySQL

### Skills: MySQL | SQL | Data Analysis | Customer Analytics | Cohort Analysis

## # ⭐ Thank you for exploring my project!
