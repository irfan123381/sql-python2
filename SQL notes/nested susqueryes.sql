create database roles;
use roles;
CREATE TABLE Departments (Department_ID INT,Department_Name VARCHAR(50));
INSERT INTO Departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance');
CREATE TABLE Employees (Employee_ID INT,Employee_Name VARCHAR(50),Salary INT,Department_ID INT);
INSERT INTO Employees VALUES
(1, 'Arun', 30000, 101),
(2, 'Bala', 40000, 101),
(3, 'Chitra', 25000, 102),
(4, 'David', 50000, 103),
(5, 'Ezhil', 35000, 103);

SELECT *FROM Employees WHERE Department_ID=(select Department_ID from Departments where Department_Name = (select Department_Name from Departments where Department_ID=101));
select Department_Name from Departments where Department_ID=101
select Department_ID from Departments where Department_Name ='IT';

select E.Employee_ID ,E.Employee_Name,E.Salary from Employees E where salary> (select avg(E2.salary) from Employees E2 where E2.department_ID = E.department_ID);