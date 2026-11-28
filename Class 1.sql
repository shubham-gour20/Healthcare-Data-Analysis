CREATE DATABASE mysample;
use mysample;
create table student(studentid int, firstname varchar(150),lastname varchar(150),gender varchar(150), city varchar(160));
insert into student values
(1, 'Rashmi', 'Joshi','Female','Nagpur');
insert into student values
(2, 'Sanjog', 'Meshram','Male','Mumbai'),
(3, 'Arpana', 'Bhajbhuje','Female','Nagpur'),
(4, 'Jatin', 'Joshi','Female','Nagpur'),
(5, 'Rati', 'Fulpagar','Female','Chandrapur');
ALTER TABLE student
ADD Email varchar(255);
ALTER TABLE student
DROP COLUMN city;
SELECT * FROM student
WHERE Gender ='Female' OR Firstname='kuldip';
SELECT * FROM student
ORder by Firstname ASC;
SELECT * FROM student
ORder by lastname DESC;
SELECT * FROM student
ORder by lastname DESC,Gender ASC;
set sql_safe_updates=0;
UPDATE student
set Email ='sales@zappkode.com'
where Email is null;
update student
set email='aparna@gamil.com.com'
where firstname='Arpana';
update student
set email='jatin@gamil.com.com'
where firstname='jatin';
update student
set email='rati@gamil.com.com'
where firstname='Rati';
update student
set email='sanjog@gamil.com.com'
where firstname='Sanjog';
update student
set email='rashmi@gamil.com.com'
where firstname='Rashmi';