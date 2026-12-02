create database

## order by in windows function 
## the order which in windows function Process in the rows 
##normal order by will use in outside , windows order by will use in inside 
select name,salary , rownumber() over (order by salary desc ) as row_num from employee;

# row number as a unique sequentital number to each row 
select name, dep,salary,row_number() over (order by dep) from employee;
#ranking 
# rank  asign  the same rank to rows  with these  ssame values  and leaves gap after tied rank
#dense_rank
#assign  the same rank to equal values  but not leave gap after tie 
select name ,salary, dense_rank() over(order by salary) as salary_rank from employee;
#ntie 
#ntie divide the row into a specfied number or group or  bucket 
select salary ,dep, ntie(4) over(order by dep ) from employees;

#lag()
lag get value from an previous row 
select name, salary,lag(salary over (order by dep)from employees

#lead 
#lead gets a value from a following rows 
select name , salary , lead (salary) over (order by dep ) from employees ;

#first 