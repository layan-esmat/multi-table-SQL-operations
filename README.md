# Project Name: Multi-Table SQL Operations 

## Description
This project demonstrates advanced SQL operations using multiple related tables within a MySQL database.
It focuses on data processing techniques such as JOINs, subqueries, grouping, and set comparison operators (ALL, ANY).
The goal is to understand and implement relationships between tables and retrieve combined data efficiently.

---


## Tables Overview

### 1. Departments
Stores department information.

| Column Name     | Data Type     | Description               |
|------------------|---------------|---------------------------|
| DepartmentID     | INT (PK)      | Unique department number  |
| DepartmentName   | VARCHAR(50)   | Name of the department    |

---

### 2. Employees1
Contains employee details and links each employee to a department.

| Column Name      | Data Type     | Description                        |
|------------------|---------------|------------------------------------|
| EmpID            | DECIMAL(3,0) (PK) | Unique employee ID               |
| EmployeeName     | VARCHAR(50)   | Employee's full name              |
| Nationality      | VARCHAR(30)   | Country of origin                 |
| Qualification    | VARCHAR(30)   | Educational qualification         |
| Salary           | DECIMAL(7,2)  | Monthly salary                    |
| AppointmentDate  | DATE          | Hiring date                       |
| Experience       | INT           | Years of experience               |
| Occupation       | VARCHAR(30)   | Job title                         |
| DepartmentID     | INT (FK)      | References Departments table       |

---

### 3. ScientificData
Holds additional academic and professional data for employees.

| Column Name        | Data Type     | Description                     |
|--------------------|---------------|---------------------------------|
| EmpID              | DECIMAL(3,0) (PK, FK) | References Employees1 table  |
| HighestQualification | VARCHAR(50) | Highest degree or certificate   |
| ExpertYears        | INT           | Years of expertise              |
| GraduationYear     | INT           | Year of graduation              |

---

## Relationships
- Each **Employee** belongs to **one Department** (via `DepartmentID`).
- Each **Employee** has **one ScientificData record** (via `EmpID`).

---

## Main Tasks and Queries

### 1. Table Creation
- Create `Departments`, `Employees1`, and `ScientificData` with primary and foreign key relationships.

### 2. Data Insertion
- Insert sample data into all tables with consistent foreign key references.

### 3. Joins
- Perform **INNER JOIN**, **LEFT JOIN**, **RIGHT JOIN**, and **NATURAL JOIN** queries between tables.
- Retrieve combined data from all three tables.

### 4. Grouping and Aggregation
- Use `GROUP BY` to summarize employee data (e.g., total salaries and average experience per department).
- Filter aggregated results with `HAVING`.

### 5. Subqueries
- Retrieve employees earning more than the average salary.
- Use correlated subqueries to compare salaries within departments.

### 6. Set Comparisons
- Use `ALL` and `ANY` to compare employee salaries across departments.

### 7. Existence Checks
- Use `EXISTS` and `NOT EXISTS` to determine which employees have corresponding scientific data.

### 8. Advanced Examples
- Use a self-join to find employees working in the same department.
- Simulate a **FULL OUTER JOIN** using `UNION` of left and right joins.

---

## How to Run
1. Open MySQL Workbench or XAMPP.
2. Create a new SQL file.
3. Copy the provided Lab 7 script.
4. Execute the script step by step.
5. Use `SELECT * FROM table_name;` to view results.

---

## Expected Learning Outcomes
- Understand one-to-many and one-to-one relationships in relational databases.
- Apply various join operations to combine data from multiple tables.
- Use aggregation, subqueries, and set operations effectively in SQL.
- Develop the ability to analyze and manipulate complex datasets using MySQL.

---
