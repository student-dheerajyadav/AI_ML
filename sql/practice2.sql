use college;
create table student(
roll_no int primary key,
name varchar(30),
city varchar(30),
marks int


);
insert into student values
(110,"adam","delhi",76),
(108,"bob","Mumbai",65),
(124,"casey","pune",94),
(112,"duke","pune",80);
select * from student where marks>75;
select city from student  group by city;
select city, max(marks) from student  group by city;
select avg(marks) from student;
alter table student
add column grade varchar(30) ;
update student
set grade="O" where marks >=80;	
update student
set grade="A" where marks >=70 And marks<=80;		
update student
set grade="B" where marks <=70 And marks>=60;
select * from student;
