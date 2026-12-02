use study;
##aggregate function:
Built in SQL function that perform calculation on multiple rows and return a single values 
#types;
min(),max(),count(),sum(),avg()
#Count :
The count function return the number of rows in an table 
Syntax:
select count (column name ) from (table name);
## practical
count()
select *from data;
select count(*) from data;
select count(*) from irfanbasha where product='keyboard';

sum()

select sum(price) from irfanbasha;
select sum(price) from irfanbasha where product= 'mouse';

alter table irfanbasha add price int ;
INSERT INTO irfanbasha (price)
VALUES (2500), (525),(25),(485),(789),(65555);

select avg(price) from data;
select avg(price) from data where product= 'mouse';

select min(price) from irfanbasha;
select min(price) from irfanbasha where product= 'mouse';

select max(price) from irfanbasha;
select max(price) from irfanbasha where product= 'mouse';
## all
select count(price),sum(price),avg(price),min(price),max(price) from data ;


## grouping by and having 

group by is used to group rows that have to same values in a specfied columns 
syntax 

select column_name , aggregate _functions(coloumn_name ) from table_name group by column_name
select customer_name, count(*) from irfanbasha group by customer_name; 
## As
why we are using AS means we can have duplicate name for that column name 

select product, count(*) as details from data group by product;

select product, sum(price) as details from data group by product; 
select product, min(price) as details from data group by product; 
select product, max(price) as details from data group by product; 

SELECT product, min(price) AS total_price FROM irfanbasha WHERE product IS NOT NULL GROUP BY product;

##having filter the result of group name 

select column_name , aggregate _functions(coloumn_name ) from table_name group by column_name having count(*)>1;

select *from data;

select product, count(*) as details from data group by product having count(*) > 2;
