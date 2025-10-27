-- datatypes
-- (1).numeric--> tinyint , smallint , mediumint , int , bigint
-- tinyint --> range from -128 to 127 == 256 (1byte) == 2**8


use regexdb;
create table tushar1(id tinyint);
insert into tushar1 values(-128);
-- insert into tushar1 values(129) --> it will give error
select * from tushar1;

-- smallint == range from          --size = (2byte) == 2**16
-- mediumint == size (4byte)     -- 2**32
-- int == size(6byte)          -- 2**64
-- bigint == size =(8byte)
-- float and double 
-- float == 4byte and double == 8byte

create table tushar2(id float , id2 double);
insert into tushar2 values(10.12345678 , 10.123456789);
select * from tushar2;

create table tushar3(id2 double(5,2));
-- insert into tushar2 values(170.12345);it give errro
insert into tushar3 values(170.12);
select * from tushar3;

create table tushar4(gender char(5));  -- we can stor max 5 character
insert into tushar4 values('abchd');
insert into tushar4 values('abc     ');
select gender , char_length(gender) from tushar4;
select * from tushar4;


create table tushar5(gender varchar(5));  -- we can stor max 5 character
insert into tushar5 values('abchd');
insert into tushar5 values('abc     ');
select gender , char_length(gender) from tushar5;

-- varchar -- variable length datatype
-- char is a datatype that is fixed type and it will truncate the wide spaces at last.
-- varchar not allow extra spaces.
-- char has better 

create table lakshitta(date datetime);
insert into lakshitta values('2004-02-26 09-15;27');
select * from lakshitta;

create table lakshitta1(date timestamp);
insert into lakshitta1 values('2004-02-26 09-15;27');
INSERT INTO lakshitta1
VALUES (CURRENT_TIMESTAMP);
select * from lakshitta1;

-- datetime -- it does not autamtically update
-- timestamp -- it automatically save the date and time when u chnge record

-- how to store images or pdf file inside the databases (do it in practical way).


-- DDL AND DML STATEMENTS
-- DDL --> Data Dfinition Language 
-- it is a kind of language used to define data using tables.

use regexdb;
create table t4(id int);       -- create statement ddl operation

-- drop --> data and table structur both are deleted (we cant't undo).
drop table t4;

create table t5(id int);

desc t5;

-- alter -- > used to change table structure.alter
alter table t5 add column name varchar(20);

desc t5;

-- DQL --> (SEELCT ,GROUP BY , JOINS , SUBQUERY) STUDIED..

alter table t5 drop column id;
desc t5;
select * from t5;

alter table t5 add column eid int primary key ;
desc t5;

-- DML --> DATA MANIPULATION LANGUAGE (INSERT , UPDATE , DELETE , MERGE)

INSERT INTO t5 values('yash',11),('aman',12);
select * from t5;

SET sql_safe_updates = 0;
update t5 set name = 'tushar';   -- without condition(all rows update)
select * from t5;

update t5 set name='regex' where eid = 11;   -- update on condition (use this method)
select * from t5;

-- delete 
-- delete from t5 (it will delete all rows from table)
delete from t5 where eid = 12;   -- this can undone (we can undo it)
select * from t5;


-- TRUNCATE -- DDL -- drop structure + recreate the structure.
truncate t5;
select * from t5;

-- DDL -- TO CREATE AN OBJECT , DROP -- USED TO DROP OBJECT , ALTER -- CHANGES IN OBJECT , TRUNCATE -- USED TO DELETING DATA BY DROP AND RECREATING STRUCTURE

-- DML -- INSERT , UPDATE , DELETE , MERGE(DOESN'T SUPPORT IN MY SQL)

create table t6(email varchar(20));
ALTER TABLE t6 
ADD COLUMN roll_number INT first;
desc t6;

drop table t6;

create table t7(email varchar(20));
alter table t7 add column roll_no int first;
desc t7;
alter table t7 add primary key(roll_no);

insert into t7(email , roll_no) values('abc@gmail.com',11);
alter table t7 add column phno varchar(20);
select * from t7;


-- windows function 
-- windows function vs group by function
-- over() in windows function.
-- group by revision











