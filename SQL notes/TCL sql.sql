create database tcl;
use tcl;
create temporary table  employee (emp_id int, emp_name varchar(50),dept varchar(20),salary int) engine = innodb;
insert into employee value (1,'irfan','it',52200),(2,'basha','THD',48811),(3,'rohit','DNA',78564),(4,'thanisha','vendor',65821),(5,'priya','AV',55364);
select * from employee;
start transaction;
update employee set salary = 10000 where emp_id = 1;
select * from employee where emp_id = 1;
commit;

# roll back 
start transaction;
update employee set salary = 30000 where emp_id = 2;
select * from employee where emp_id = 2;
commit;   
rollback;

#save point 
#it create a named point with in a  transaction 
#it allows as to undo select the changes without undoing the entire transaction 
start transaction;
update employee set salary = 4000 where emp_id = 3;
savepoint s1;
update employee set salary = 5000 where emp_id = 4;
savepoint s2;
update employee set salary = 6000 where emp_id = 5;
savepoint s3;
rollback to savepoint s2;
start transaction;
update employee set salary = 4000 where emp_id = 1;
savepoint s1;
rollback to savepoint s1;
release savepoint s1;

select * from employee;

start transaction;
update employee set salary = salary + 1000 where emp_id = 2;
select * from employee where emp_id = 2;
start transaction;
update employee set salary = salary - 1000 where emp_id = 3;
select * from employee where emp_id = 3;
rollback;
select * from employee;
lock table employee write ;
update employee set salary = 4000 where emp_id = 1;
unlock tables;

