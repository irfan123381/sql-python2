create database insprisys;
use insprisys;
CREATE TABLE Employees (emp_ID INT PRIMARY KEY,emp_name VARCHAR(50),department VARCHAR(50),salary int,bonus int);

INSERT INTO Employees (emp_ID, emp_name, department, salary, bonus)
VALUES
(101, 'Irfan', 'IT', 30000, 5000),
(102, 'Arun', 'HR', 25000, 3000),
(103, 'Priya', 'Finance', 35000, 6000),
(104, 'Vijay', 'IT', 40000, 7000),
(105, 'Anitha', 'Sales', 28000, 4000),
(106, 'Karthik', 'HR', 27000, 2500),
(107, 'Rahul', 'Finance', 32000, 4500),
(108, 'Sneha', 'Sales', 30000, 3500);

## sub querys 

select avg(salary) from employees;

select emp_name, salary from employees where salary>=30875.0000;

## we are combain both querys in the comnd 
select emp_name, salary from employees where salary>(select avg(salary)from employees);


select max(salary) from employees;
select emp_name, salary from employees where salary=(select max(salary) from employees);

CREATE TABLE depatment (emp_ID INT,department VARCHAR(50));

insert into depatment value (101,'it'),(102,'cse'),(103,'aids');
select * from employees;
select *from depatment;

drop table employees;
CREATE TABLE Employees ( id int, emp_ID INT ,emp_name VARCHAR(50),department VARCHAR(50),salary int);
INSERT INTO Employees VALUES
(1,101, 'Irfan', 'IT', 30000),
(2,101, 'Arun', 'cse', 25000),
(3,103, 'Priya', 'aids', 35000),
(4,104, 'Vijay', 'IT', 40000),
(5,105, 'Anitha', 'eee', 28000),
(6,106, 'Karthik', 'ece', 27000),
(7,106, 'Rahul', 'mech', 32000),
(8,105, 'Sneha', 'cse', 30000);
## In operator  
select*from employees where emp_id IN(select emp_id from depatment where department IN ('it','cse' );
## any operators 
select*from employees where emp_id < any (select emp_id from depatment where department IN ('it','cse'));


select emp_id from depatment where department IN ('it','cse');