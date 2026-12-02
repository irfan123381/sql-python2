Create database Shoppingdata;
use Shoppingdata;
Create table Customers (Customer_ID int , Customer_name varchar(50) not null , Email varchar(50) unique , phone varchar(15), City varchar(30));
insert into Customers values (101, "Arun", "arun@gmail.com", "9876543210", "Chennai"),
(102, "Priya", "priya@gmail.com", "9876543211", "Pondicherry"),
(103, "Karthik", "karthik@gmail.com", "9876543212", "Coimbatore"),
(104, "Divya", "divya@gmail.com", "9876543213", "Madurai"),
(105, "Rahul", "rahul@gmail.com", "9876543214", "Salem");
insert into Customers values (102, 'sanmugan', 'sanmugam@gmail.com',"12345678",'chennai');
insert into Customers values (107,'velu','priya@gmail.com',"9876543",'Chennai');
ALTER TABLE Customers MODIFY COLUMN phone varchar(15);
select *from Customers;
delete From Customers where Customer_ID = 102;