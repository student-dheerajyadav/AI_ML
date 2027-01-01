create database Arya;
drop database Arya;

use Arya;
create table student(
roll_no int,
name varchar(30),
age int

);
insert into student values(101,"Dheeraj",21),(102,"Anushka",21);
select * from student;
show databases;
show tables;
drop table user;
use instagram;
show tables;
drop table user;
use instagram;
show tables;
create table user(
id int,
age int,
name varchar(30) NOT NULL,
email varchar(50) unique,
followers int default 0,
following int,
constraint age_check check (age>=13),
primary key (id)
);
create table posts (
id int primary key,
content varchar(30),
user_id int,
foreign key (user_id) references user(id)

);
insert into user values(101,21,"Dheeraj","yadavDheeraj@gmail.com",1123,2);
insert into user values(105,17,"eve","eve@gmail.com",400,135),(106,13,"Farha","farha@gmail.com",10000,1000),(107,20,"harry","harry@gmail.com",15,200);
select * from user;
select name  ,followers ,age from user where age >18
limit 1;
select * from user order by followers;
select max(followers) from user;
select count(age) from user
where age =21
