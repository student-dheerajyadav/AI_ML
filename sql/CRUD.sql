create database Arya;
drop database Arya;

use Arya;
create table student(
roll_no int,
name varchar(30),
age int

);
insert into student values(101,"Dheeraj",21),(102,"Anushka",21);


drop table user;
use instagram;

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

insert into user values(101,21,"Dheeraj","yadavDheeraj@gmail.com",1123,2);
insert into user
(id ,name,email,following) values
(108,"gemini","gem@gmail.com",120);

select name  ,followers ,age from user where age >18
limit 1;


update user
set followers=500
where age=13;

delete from user
where age=13;
alter table user
add column city varchar(30) default "Delhi";
alter table user
drop column age;
alter table insta_user
rename to user;
alter table user
change column followers subs int default 0;
alter table user
modify subs int default 5;
select * from user;
drop table posts;
truncate table user;
