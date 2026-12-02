create database colour ;
use colour;
CREATE TABLE Departments (Department_ID INT PRIMARY KEY,Department_Name VARCHAR(50));
INSERT INTO Departments VALUES(1, 'IT'),(2, 'HR'),(3, 'Finance'),(4, NULL),(5, 'Sales');
CREATE TABLE Employees (Employee_ID INT PRIMARY KEY,Employee_Name VARCHAR(50),Salary INT NOT NULL,Department_ID INT,FOREIGN KEY (Department_ID)REFERENCES Departments(Department_ID));
INSERT INTO Employees VALUES(101, 'Arun', 30000, 1),(102, 'Priya', 35000, 2),(103, 'Vijay', 40000, 1),(104, 'Anitha', NULL, 3),(105, 'Karthik', 32000, 5),(106, 'Rahul', 25000, NULL),(107, NULL, NULL, NULL);
select E.employee_ID,E.Employee_name,E.salary,D.department_name from employees E inner  JOIN departments D ON E.department_ID = D.department_ID;
ALTER TABLE Employees MODIFY Salary INT NULL;