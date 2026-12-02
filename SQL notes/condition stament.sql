##conditional statement 
create database schooldb;
use schooldb;
CREATE TABLE Students (Student_ID INT PRIMARY KEY,Name VARCHAR(50) NOT NULL,Marks INT);

INSERT INTO Students (Student_ID, Name, Marks)VALUES(101, 'Arun', 85),(102, 'Priya', 92),(103, 'Vijay', 78),(104, 'Anitha', 88),(105, 'Karthik', 95);

SELECT * FROM Students;	

select Name,Marks,case when marks >=90 then'excellent' 
						when marks >=50 then 'pass' 
                        else 'fail' 
                        end as grade 
                        from students;

update students set name='NULL' where student_ID IN (101,104);
update students set marks= null where student_ID = 103;

##coalesce
select name,marks,coalesce(name,marks) as details from students;

UPDATE students SET marks = 92 WHERE student_ID = 103;
## null if 
select name,marks,nullif(marks,92) as result from students ;
## if null 
select name,marks,ifnull(marks,50 ) from students;



