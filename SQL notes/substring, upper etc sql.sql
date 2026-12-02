#string functions
string functions aree in built mysql functions used to perform operations on text (strings) values 


#concat
#the cancat() functions joins two or more strings into a single string 
use study;
select *from data;
select concat(product,'_',price)as details from data;


#upper()
#upper() function convertes all letter into uppercase

select upper(product)from data;

#lower 
#lower functions= converts all letter into lowercase
select lower(product) from data;

#lenth()
#lenth() functions return the number of character in a string 

select length(product) from data;

#trim()
#trim() functions removes unwanted space from the begining and end of a string .
select trim('    jogn    ');

## replace()
#the replace () functions replace on word or character with another with charcter 

select replace(product,'a','@') from data;


#substring 
the substring () functions extracts part of a string 

select substring (product,1,3) from data;


#left()
#left functions return charcter from the left side of a string 

select left(product,2) from data;
select right(product,2) from data;


#current data  
current date returns the current data recordings to the mysql server date time 

select current_date() as today;


#currect_timestamp()
currect_timestamp returns the current date and time
select currect_timestamp();


#date_add()
#date_add() is used to add a specfied amount of time to a date 

select date_add('2024-01-15', interval 10 month);


select date_add(product, interval 5 days) from data;

select *from data;


SELECT DATE_ADD('2026-10-17', INTERVAL 5 DAY) AS New_Date,Customer_Name,Product FROM data;

#datediff()
#datediff() return the number of date between two dates ;
select datediff('2026-05-20','17-06-30');


#extract 
extract90 is used to extrate a specfic part of a date , such a year day hours mins second 

