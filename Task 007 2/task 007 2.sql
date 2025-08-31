create database task0072
go

use task0072
go

create schema task2
go

--1. Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
create table employees (
    id int,
    Name varchar(50),
    Salary decimal
)

--2.Add a new column named "Department" to the "Employees" table with data type varchar(50).
alter table employees
add department VARCHAR(50)

--3.Remove the "Salary" column from the "Employees" table.
alter table employees
drop column Salary;

--4.Rename the "Department" column in the "Employees" table to "DeptName".
EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN';

--5.Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
create table Projects (
    ProjectID INT,
    ProjectName VARCHAR(50)
)

--6.Add a primary key constraint to the "Employees" table for the "ID" column.
alter table employees
add constraint employees primary key (id)

--7.Add a unique constraint to the "Name" column in the "Employees" table.
alter table employees
add constraint employees unique(name)

--8.Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
create table customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(50),
    Status VARCHAR(50)
)

--9.Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
alter table customers
add constraint customers unique(FirstName)

alter table customers
add constraint customers unique(LastName)

--10.Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
create table orders (
    OrderID INT,
    CustomerID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL
)

--11.Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero
alter table orders
add constraint totalamount CHECK (TotalAmount > 0);

--12.Create a schema named "Sales" and move the "Orders" table into this schema.
create schema sales
go

alter schema sales
transfer orders

--13.Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'sales.orders', 'SalesOrders';
