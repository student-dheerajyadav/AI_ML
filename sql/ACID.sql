select @@autocommit;
set autocommit=0;
create Database prime;
use prime;
create table accounts (
id int primary key auto_increment,
name varchar(30),
balance Decimal(10,2)
);
insert into accounts (name,balance)values
("adam",500.00),
("BOb",300.00),
("charlie",1000.00);

select * from accounts;

-- teansaction
start transaction;

update accounts 
set balance=balance-50 where id=1;
update accounts 
set balance=balance+50 where id=2;
commit ;


-- rolback
update accounts 
set balance=balance-50 where id=1;
commit;
update accounts 
set balance=balance+50 where id=2;
rollback ;


-- savepoints

update accounts 
set balance=balance+1000 where id=1;
savepoint after_wallet_topup;
update accounts 
set balance=balance+10 where id=1;
-- error
rollback to after_wallet_topup;

commit;
