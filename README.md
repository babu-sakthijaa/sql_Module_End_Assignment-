# E-Learning Sales Analysis using MySQL

## 📌 Project Overview

This project focuses on analyzing an online learning platform's purchase data using **MySQL**.

The platform offers different digital courses to learners across multiple countries. Each learner can purchase multiple courses, and each course belongs to a specific category.

The main objective is to analyze learner purchasing behavior, course popularity, sales trends, and category-wise revenue to generate meaningful business insights.

As an aspiring Data Analyst, I completed this project to improve my SQL skills and gain practical experience in relational database management and data analysis.

## 🎯 Project Objectives

- Design and create a relational database using MySQL.
- Create tables with Primary Keys and Foreign Keys.
- Insert and manage sample learner, course, and purchase data.
- Retrieve data using INNER JOIN, LEFT JOIN, and RIGHT JOIN.
- Analyze learner spending and purchasing behavior.
- Identify the most popular courses and categories.
- Perform analysis using subqueries and correlated subqueries.
- Use CTEs, CASE expressions, and NULL-handling functions.
- Create a reusable SQL view for category performance.

## 🛠️ Tools & Technologies

- **MySQL** – Database Management System
- **SQL** – Structured Query Language
- **MySQL Workbench** – SQL Query Editor

## 📂 Database Structure

This project uses three relational tables.

### 1. Learners Table

| Column Name | Description |
|---|---|
| learner_id | Unique learner ID (Primary Key) |
| full_name | Learner name |
| country | Country of residence |

### 2. Courses Table

| Column Name | Description |
|---|---|
| course_id | Unique course ID (Primary Key) |
| course_name | Course title |
| category | Course category |
| unit_price | Price per course |

### 3. Purchases Table

| Column Name | Description |
|---|---|
| purchase_id | Unique purchase ID (Primary Key) |
| learner_id | Learner reference (Foreign Key) |
| course_id | Course reference (Foreign Key) |
| quantity | Number of courses purchased |
| purchase_date | Date of purchase |

## 1. Database Setup & Data Entry

- Created a database named `elearningdb`.
- Created Learners, Courses, and Purchases tables.
- Defined Primary Key and Foreign Key relationships.
- Used appropriate data types for each column.
- Inserted sample records:
  - 5 learners
  - 5 courses
  - 7 purchase records

## 2. Data Exploration Using JOINS

Used different SQL joins to combine learner, course, and purchase information.

| JOIN Type | Purpose |
|---|---|
| INNER JOIN | Retrieve matching learner, course, and purchase records |
| LEFT JOIN | Display all learners or courses, including those without matching records |
| RIGHT JOIN | Display all courses, including courses without purchases |

### Combined Purchase Analysis

Displayed the following information:

- Learner Name
- Course Name
- Category
- Quantity
- Total Amount
- Purchase Date

Formatted purchase amounts to two decimal places and sorted records by highest total amount.

## 3. Core Analytical Queries (Q1–Q5)

### Q1. Learner Spending Analysis
- Calculate each learner's total spending.
- Display learner names and their countries.

### Q2. Top 3 Most Purchased Courses
- Identify the three most purchased courses based on total quantity.

### Q3. Category Performance
- Calculate total revenue for each category.
- Find the number of unique learners in each category.

### Q4. Multi-Category Learners
- Identify learners who purchased courses from more than one category.

### Q5. Unpurchased Courses
- Find courses that have never been purchased.

## 4. Subqueries & Correlated Subqueries (Q6–Q8)

### Q6. Above-Average Spending
- Identify learners whose total spending is higher than the average learner spending.

### Q7. Course Price Comparison
- Find courses whose price is higher than at least one course in the Beginner category.

### Q8. Country-Wise Spending Analysis
- Identify learners who spend more than the average spending in their country.

## 5. CTE, CASE, NULL Handling & VIEW (Q9–Q12)

### Q9. Common Table Expression (CTE)
- Calculate total spending for each learner using a CTE.
- Display learners whose spending is above 10,000.

### Q10. CASE Expression

Classify learners based on their total spending:

| Spending Range | Classification |
|---|---|
| Above 15,000 | High Value |
| 8,000–15,000 | Medium Value |
| Below 8,000 | Low Value |

### Q11. NULL Handling
- Display all courses, including courses without purchases.
- Replace NULL purchase counts with 0 using `IFNULL()` or `COALESCE()`.

### Q12. SQL VIEW

Created a view named `category_performance_view` containing:

- Category
- Total Revenue
- Number of Purchases
- Average Revenue per Purchase

This view helps summarize category-wise business performance.

## 📊 Key Business Analysis Areas

- Analyze total spending by learners.
- Identify the most popular courses.
- Compare revenue across course categories.
- Understand learner purchasing behavior.
- Find learners purchasing from multiple categories.
- Identify courses with no purchases.
- Compare learner spending within countries.
- Classify learners based on spending levels.
- Evaluate category-wise revenue performance.

## 📚 SQL Concepts Learned

- Database Creation
- CREATE TABLE and INSERT INTO
- Primary Key and Foreign Key
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- DISTINCT and GROUP BY
- Aggregate Functions (SUM, AVG, COUNT)
- HAVING and ORDER BY
- Subqueries
- Correlated Subqueries
- Common Table Expressions (CTE)
- CASE Expression
- IFNULL() and COALESCE()
- CREATE VIEW

## 📁 Project Structure

```text
mysql-e-learning-sales-analysis/
│
├── sql/
│   └── elearning_sales_analysis.sql
│
├── screenshots/
│   └── query_outputs.png
│
└── README.md
```

## 🏁 Conclusion

This project helped me understand how SQL can be used to analyze real-world e-learning purchase data. I gained practical experience in relational database design, joins, subqueries, CTEs, CASE expressions, and views.

The analysis provides useful insights into learner spending, course popularity, and category-wise revenue performance.

This project is part of my learning journey as an **Aspiring Data Analyst**.

## 👨‍💻 About Me

I am an aspiring Data Analyst interested in exploring data and discovering meaningful business insights. I am continuously improving my skills in SQL, Excel, Power BI, and Python through hands-on projects.

**Thank you for visiting my GitHub repository!**
