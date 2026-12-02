create database study ;
use study;
create table materials(customer_ID int primary key , Customer_Name varchar(50), product varchar(20));
# Foreign key 
foreign key is column that creates a realtionship between two tables 
Create table materials1(customer_ID int , product varchar(20), foreign key (customer_ID) REFERENCES materials(customer_ID));
insert into materials values (101,'Irfan','watches'),(102,'basha','phone');
insert into materials1 values (101,'speacker'),(102,'backcase');
insert into materials1 values (103,'books');

# Sorting :

 Sorting means arranging record in a specific order based on one or more colums 

select column_name from table_name order by column_name 

 use study;
select *from irfanbasha;
select *from irfanbasha where product = 'WirelessMouse' order by customer_name desc;