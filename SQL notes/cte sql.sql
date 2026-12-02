create database cte;
use cte 
CREATE TABLE Employees (Employee_ID INT,Employee_Name VARCHAR(50),Salary INT,Department_ID INT);
INSERT INTO Employees VALUES
(1, 'Arun', 30000, 101),
(2, 'Bala', 40000, 101),
(3, 'Chitra', 25000, 102),
(4, 'David', 50000, 103),
(5, 'Ezhil', 35000, 103);
select * from employees;
select Employee_ID,salary from employees where salary>(select avg(salary) from Employees);

with avg_value as (select avg(salary) as average from employees) select Employee_ID,salary from employees where salary>(select average from avg_value);

#2

with IT_emp as (select * from employees where dept='IT') IT_avg as (select avg(salary) as avg_salary from IT_emp) select emp_name,dept,salary from IT_emp where salary (select avg(salary) from IT_emp);



#regressive 
create table ref(id int , name varchar(50), ref_id int);
insert into ref value (1,'aaa',null),(2,'bbbb',1),(3,'ccccc',2),(4,'fff',3),(5,'gggg',4),(6,'dddd',5);