create database CompanyData;
use CompanyData;
create table Employees(Employee_ID int, Employee_Name varchar(50), Department varchar(30), Salary decimal(10,2), City varchar(30));
insert into Employees values (1, "prasana", "IT", 52000, "Chennai"), (2, "velu", "support", 35000, "thousand light "),(3, "rajesh", "IT", 25000, "spencer"),(4, "kevin", "Finance", 38000, "Bangalore"),(5, "Arun", "HR", 30000, "Coimbatore"),(6, "ramya", "IT", 50000, "Chennai");
#comparison operators 
select * from Employees where Department = 'IT';
select * from Employees where salary > 25000 ;
select * from employees where salary >= 35000;
select * from employees where salary <> 25000;
select * from employees where salary != 35000;
#logical opearetors ;
select * from employees where department ='IT' AND salary = 25000;
select * from employees where  department = 'IT' OR salary= 25000;
select * from employees where NOT department = 'IT';
select * from employees where salary  Between 25000 and 50000;
select * from employees where  department IN ('IT','Finance');
select * from employees where  department NOT IN ('IT','Finance');
select * from employees where Department LIKE "__p%";
select * from employees where Department LIKE "%e";
select * from employees where Department LIKE "%pp%";
select * from employees where Department LIKE "%an%";
select * from employees where Department LIKE "__p____";
update employees set salary = null where employee_ID = 2;
select *from employees;
select * from employees where salary IS NOT NULL ;
select * from employees where 





