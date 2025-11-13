create database lab7;
use lab7;

-- TABLE1
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE
);

-- TABLE2
CREATE TABLE Employees1 (
    EmpID DECIMAL(3,0) PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Nationality VARCHAR(30) NOT NULL,
    Qualification VARCHAR(30),
    Salary DECIMAL(7,2) CHECK (Salary > 0),
    AppointmentDate DATE NOT NULL,
    Experience INT,
    Occupation VARCHAR(30),
    DepartmentID INT,
    CONSTRAINT fk_emp_department FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- TABLE3
CREATE TABLE ScientificData (
    EmpID DECIMAL(3,0),
    HighestQualification VARCHAR(50),
    ExpertYears INT,
    GraduationYear INT,
    PRIMARY KEY (EmpID),
    CONSTRAINT fk_sci_emp FOREIGN KEY (EmpID) REFERENCES Employees1(EmpID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Departments (DepartmentName) VALUES
('IT'), ('Finance'), ('HR'), ('Medical'), ('Research');

SELECT* FROM Departments;

--  NOTE: EmpID values chosen to be DECIMAL(3,0) consistent with PK definitions


INSERT INTO Employees1
(EmpID, EmployeeName, Nationality, Qualification, Salary, AppointmentDate, Experience, Occupation, DepartmentID)
VALUES
(101, 'Ahmad Saleh', 'Saudi', 'BA',   5000.00, '2001-01-01', 2, 'TA',        1),
(102, 'Khaled Al Ahmadi', 'Saudi', 'MSc', 7500.00, '2002-02-02', 4, NULL,       2),
(103, 'Fahad Abdullah', 'Syrian', 'MSc', 7000.00, '2003-03-03', 2, 'Lecturer',  1),
(104, 'Adel Ahmad', 'Egyptian', 'PhD',  9000.00, '2004-04-04', NULL, 'Doctor',   4),
(105, 'Rami Omar', 'Saudi', 'PhD',   11500.00,'2005-05-05', 8, 'Doctor',    4),
(106, 'Samer Mohmad', 'Syrian', 'PhD', 9500.00, '2006-06-06', 3, 'Doctor',    4),
(107, 'Lina Faris', 'Jordanian', 'BSc', 4200.00, '2018-09-01', 1, 'Technician',3);

SELECT * FROM Employees1;

INSERT INTO ScientificData (EmpID, HighestQualification, ExpertYears, GraduationYear)
VALUES
(101, 'BA Computer Science', 3, 2000),
(102, 'MSc Software Engineering', 5, 2001),
(103, 'MSc AI', 4, 2002),
(104, 'PhD Medicine', 7, 2003),
(105, 'PhD Medicine', 8, 2004),
(106, 'PhD Medicine', 6, 2005),
(107, 'BSc Nursing', 1, 2017);

SELECT * FROM ScientificData;

-- inner equi join (employees1 <-> departments)


-- STOPPED HERE


SELECT e.EmpID, e.EmployeeName, e.Nationality, e.Salary, d.DepartmentName 
FROM Employees1 AS e 
INNER JOIN Departments AS d
ON e.DepartmentID = d.DepartmentID
ORDER BY e.EmployeeName;

-- JOIN with ScientificData (3-table join)

SELECT e.EmpID, e.EmployeeName, d.DepartmentName, s.HighestQualification, s.ExpertYears
FROM Employees1 e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
JOIN ScientificData s ON e.EmpID = s.EmpID
ORDER BY d.DepartmentName, e.EmployeeName;

-- USING clause example (works when join columns have same name)
SELECT e.EmployeeName, d.DepartmentName, e.DepartmentID
FROM Employees1 e
JOIN Departments d USING (DepartmentID);

-- -- Example (Employees1 and ScientificData share EmpID)
SELECT * FROM Employees1 NATURAL JOIN ScientificData;

-- LEFT and RIGHT OUTER JOINS
--  Left join: all employees, with scientific data if exists
SELECT e.EmpID, e.EmployeeName, s.HighestQualification FROM Employees1 e
LEFT JOIN ScientificData s ON e.EmpID = s.EmpID
ORDER BY e.EmpID;

--  Right join: all scientific-data rows, even if no matching employee (rare here)
SELECT e.EmpID, e.EmployeeName, s.HighestQualification FROM Employees1 e
RIGHT JOIN ScientificData s ON e.EmpID = s.EmpID
ORDER BY s.EmpID;

-- FULL OUTER JOIN workaround in MySQL (UNION of LEFT and RIGHT minus intersection)
SELECT e.EmpID, e.EmployeeName, s.HighestQualification
FROM Employees1 e
LEFT JOIN ScientificData s ON e.EmpID = s.EmpID
UNION
SELECT e.EmpID, e.EmployeeName, s.HighestQualification
FROM Employees1 e
RIGHT JOIN ScientificData s ON e.EmpID = s.EmpID;

-- Aggregation with GROUP BY (per department)
SELECT d.DepartmentName,
       COUNT(e.EmpID) AS EmployeeCount,
       ROUND(AVG(e.Salary),2) AS AvgSalary,
       SUM(COALESCE(e.Experience,0)) AS SumExperience
FROM Departments d
LEFT JOIN Employees1 e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName
ORDER BY EmployeeCount DESC;

-- HAVING: departments with avg salary > 8000
SELECT d.DepartmentName, ROUND(AVG(e.Salary),2) AS AvgSalary
FROM Departments d
JOIN Employees1 e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName
HAVING AVG(e.Salary) > 8000;

-- Simple subquery: employees with salary above company average
SELECT EmpID, EmployeeName, Salary
FROM Employees1
WHERE Salary > (SELECT AVG(Salary) FROM Employees1);

-- Correlated subquery: employees who earn more than the avg in their department
SELECT e.EmpID, e.EmployeeName, e.Salary, e.DepartmentID
FROM Employees1 e
WHERE e.Salary > (
    SELECT AVG(e2.Salary)
    FROM Employees1 e2
    WHERE e2.DepartmentID = e.DepartmentID
);

-- ANY example
SELECT EmpID, EmployeeName, Salary
FROM Employees1
WHERE Salary > ANY (SELECT Salary FROM Employees1 WHERE DepartmentID = 4);

-- ALL example: employees whose salary > all salaries of department 2 (if any)
SELECT EmpID, EmployeeName, Salary
FROM Employees1
WHERE Salary > ALL (SELECT Salary FROM Employees1 WHERE DepartmentID = 2);

SELECT e.EmpID, e.EmployeeName
FROM Employees1 e
WHERE EXISTS (SELECT 1 FROM ScientificData s WHERE s.EmpID = e.EmpID);

-- Not exists: employees without scientific profile
SELECT e.EmpID, e.EmployeeName
FROM Employees1 e
WHERE NOT EXISTS (SELECT 1 FROM ScientificData s WHERE s.EmpID = e.EmpID);

SELECT e.EmpID, e.EmployeeName, d.DepartmentName, s.HighestQualification, e.Salary
FROM Employees1 e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN ScientificData s ON e.EmpID = s.EmpID
ORDER BY e.Salary DESC
LIMIT 3;

SELECT a.EmpID AS EmpA, a.EmployeeName AS NameA, b.EmpID AS EmpB, b.EmployeeName AS NameB, a.DepartmentID
FROM Employees1 a
JOIN Employees1 b ON a.DepartmentID = b.DepartmentID AND a.EmpID < b.EmpID
ORDER BY a.DepartmentID, a.EmpID;

CREATE INDEX idx_emp_nationality ON Employees1 (Nationality);