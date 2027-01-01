show databases;
use college;
show tables;
drop table student,teacher;

create table teacher(
id int primary key,
name varchar(30),
subject varchar(30),
salary int
);
insert into teacher (id , name, subject, salary)
values
(23,"ajay","math",50000),
(47,"bharat","english",60000),
(18,"chetan","chemistry",45000),
(9,"divya","physics",75000);

select * from teacher where salary>55000;
alter table teacher
change salary ctc int;
set sql_safe_updates=0;
update teacher
set ctc =ctc+0.25*ctc;
alter table teacher
add column city varchar(30) default "gargaon";
select * from teacher;
alter table teacher
drop ctc;


