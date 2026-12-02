create database CollegeDB;
use CollegeDB;
create table Students(Student_ID int, Student_Name varchar(25),Age int, Department varchar(30),Marks int);
insert into Students values(1,"Arjun",21,"IT",90),(2,"Harie",21,"CSE",88),(3,"Kavin",22,"MECH",79),(4,"Mohan",22,"IT",70),(5,"Sasi",20,"CSE",98);
Select * from Students;
select Student_Name,Department from Students;
select * from Students where Marks>80;