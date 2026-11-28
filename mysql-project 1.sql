CREATE DATABASE mysqlproject;
use mysqlproject;

-- create 1st table
create table employees(
employeeid int primary key,
firstname varchar(50),
lastname varchar(50),
departmentid int,
joineddate date,
salary decimal(10,2)
);

-- create 2nd table
create table departments(
departmentid int primary key,
departmentname varchar(100)
);

-- CREATE 3rd TABLE
CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
EmployeeID INT,
OrderDate DATE,
TotalAmount DECIMAL(10,2),
FOREIGN KEY (EmployeeId) REFERENCES Employees(EmployeeID)
);

-- CREATE 4th TABLE
CREATE TABLE Products(
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL (10,2)
);

-- CREATE 5th TABLE
CREATE TABLE Customers(
CustomerId INT PRIMARY KEY,
CustomerName VARCHAR(100),
ContactName VARCHAR(50),
Country varchar(50)
);

INSERT INTO Employees
VALUES   
(1, 'Harshal', 'Nikhade', 1, '2020-01-15', 50000.00),    
(2, 'Minal', 'Lanjhewar', 2, '2019-03-20', 60000.00),    
(3, 'Khushi', 'Misar', 1, '2021-05-10', 55000.00),    
(4, 'Nishar', 'Meshram', 3, '2018-11-01', 80000.00),    
(5, 'Pallavi', 'Chaudhari', 2, '2019-03-24', 60000.00),    
(6, 'Shubham', 'Gour', 1, '2021-05-10', 55000.00),    
(7, 'Naman', 'Taori', 3, '2018-12-01', 90000.00),    
(8, 'Harshal', 'Gajbhiye', 2, '2019-04-20', 60000.00),    
(9, 'Vivek', 'Nimbholkar', 1, '2021-05-10', 55000.00),    
(10, 'Roshan', 'Vaidya', 3, '2018-12-15', 75000.00),    
(11, 'Disha', 'Kamble', 2, '2019-03-26', 60000.00),   
(12, 'Pravina', 'Dighore', 1, '2021-07-10', 55000.00),   
(13, 'Gunjan', 'Saxena', 3, '2018-11-28', 75000.00),   
(14, 'Achal', 'Wankhede', 2, '2019-08-20', 66000.00),   
(15, 'Aditi', 'Misra', 1, '2021-05-10', 55000.00);

INSERT INTO Departments 
VALUES    
(1, 'Sales'),    
(2, 'Marketing'),    
(3,'Finance');

INSERT INTO Orders
VALUES    
(1, 1, '2023-06-10', 1500.00),    
(2, 2, '2023-06-11', 2500.00),    
(3, 3, '2023-06-12', 1800.00),    
(4, 4, '2023-06-13', 1200.00),    
(5, 5, '2023-06-14', 2000.00),    
(6, 6, '2023-06-10', 1500.00),    
(7, 7, '2023-06-11', 2500.00),    
(8, 1, '2023-06-12', 1800.00),    
(9, 2, '2023-06-13', 1200.00),    
(10, 3, '2023-06-14',2000.00);

INSERT INTO Products
VALUES    
(1, 'Laptop', 'Electronics', 1200.00),    
(2, 'Smartphone', 'Electronics', 800.00),    
(3, 'Printer', 'Electronics', 300.00),    
(4, 'Desk', 'Furniture', 400.00),   
(5, 'Chair', 'Furniture',100.00);

INSERT INTO Customers
VALUES    
(1, 'ABC Company', 'Riyaz Mustafa', 'USA'),    
(2, 'XYZ Corporation', 'Kavita Kapoor', 'Canada'),    
(3, 'PQR Ltd', 'Milind Narethe', 'UK'),    
(4, 'MNO Enterprises', 'Prakash Katolli','Australia');

select*from departments;
select*from employees;
select*from orders;
select*from products;
select*from customers;

-- PERFORMING JOIN
SELECT e.employeeID, e.firstName, e.LastName, d.DepartmentName
FROM employees e
JOIN Departments d ON e.departmentID=d.DepartmentID;

select distinct departmentname
from departments;

select * from employees
where salary>55000;

select * from orders where orderdate>'2023-06-10';

select * from employees order by lastname asc;

select * from products order by price desc;

select departmentid,count(*) as employeecount
from employees
group by departmentid;

select employeeid,sum(totalamount) as totalordersamount
from orders
group by employeeid;

select count(*) as totalorders
from orders;

select departmentid,avg(salary) as avgsalary
from employees
group by departmentid;

select departmentid,avg(salary) as avgsalary
from employees
group by departmentid
having avg(salary)>55000;

/* select departmentid,avg(salary) as avgsalary
from employees
group by departmentid
where avg(salary)>55000; */

select employeeid,count(*) as numorders
from orders
group by employeeid
having count(*)>2;

insert into employees
values
(16,'Rupali','Sachdev',2,'2023-01-20',62000.00);

update employees
set salary=68000.00
where employeeid=1;

set sql_safe_updates=0;

delete from employees
where firstname='Minal';

delete from orders
where orderid=4;

-- calculate total salary expense per department
select d.departmentname,sum(e.salary) as totalsalaryexpense
from employees e
inner join departments d on e.departmentid=d.departmentid
group by d.departmentname;

-- calculate total salary expense per department using cte
with deptsalaryexpense as(
select d.departmentname,sum(e.salary) as totalsalaryexpense
from employees e
inner join departments d on e.departmentid=d.departmentid
group by d.departmentname
)
select * from deptsalaryexpense;

create procedure calculatetotalsalaryexpenses()
  select d.departmentname,sum(e.salary) as totalsalaryexpenses
  from employees e
  inner join departments d on e.departmentid=d.departmentid
  group by d.departmentname;

call calculatetotalsalaryexpenses();

select e.employeeid,e.firstname,sum(o.totalamount) as totalorderamount
from employees e
left join orders o on e.employeeid=o.employeeid
group by e.employeeid
order by totalorderamount desc
limit 3;

select e.employeeid,e.firstname,e.lastname,max(o.orderdate) as totalorderamount
from employees e
left join orders o on e.employeeid=o.employeeid
group by e.employeeid ;

select year(joineddate) as joinyear,avg(salary) as averagesalary
from employees
group by year(joineddate)
order by joinyear;

select d.departmentid,d.departmentname
from departments d
left join employees e on d.departmentid=e.departmentid
where e.employeeid is null;

-- using row numbers
select employeeid,firstname,lastname,
row_number() over (order by salary desc) as rownum
from employees;

-- using rank()
select employeeid,firstname,lastname,
rank() over (partition by departmentid order by salary desc) as deparmentrank
from employees;

select e.employeeid,e.firstname,e.lastname,d.departmentname,e.salary,
rank() over (partition by e.departmentid order by salary desc) as deparmentrank
from employees e
inner join departments d on e.departmentid=d.departmentid;

select employeeid,firstname,lastname,
dense_rank() over (order by salary desc) as higgestsalaryrank
from employees;

select employeeid,salary,
lag(salary) over (order by joineddate) as prevsalary
from employees;

select employeeid,firstname,lastname,joineddate,
date_add(joineddate,interval 1 year) as oneyearlater,
date_sub(joineddate, interval 1 month ) as onemonthearlier
from employees;

select employeeid,firstname,lastname,joineddate,
date_format(joineddate,'%d-%m-%Y')as formattedjoindate
from employees;

select * from employees
where firstname='Harshal';

select * from employees
where joineddate < '2020-01-01';

select firstname,salary from employees
where salary > 60000;

select * from employees where departmentid='1'  order by joineddate;

select * from employees 
where salary between 50000 and 70000 ;

select sum(salary) from employees
where departmentid=3;

select departmentid, count(*) as numberofemployees from employees group  by departmentid;

select departmentid, avg(salary) as avgsalary from employees group by departmentid;

select e1.employeeid,e1.firstname,e1.salary
from employees e1
join employees e2 on e1.salary = e2.salary and e1.employeeid != e2.employeeid
order by e1.salary;