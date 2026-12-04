-- =============================================================
-- PROJECT : DATA DIGGER
-- Topic : E-Commerce  Store Database
-- DBMS : MySQL
-- Run this file from top to bottom in MySQL Workbench.
-- =============================================================

-- step : 1  Create and select the database

create database if not exists data_digger_db;
use data_digger_db;

-- 1. Customer Table
create table Customer(
CustomerID int primary key,
`Name` varchar(100) ,
Email varchar(100) ,
Address varchar(255)
);

-- inserting data
insert into Customer (CustomerID, `Name`, Email, Address) values
(1, 'Alice', 'alice@gmail.com', 'Surat'),
(2, 'Rahul', 'rahul@gmail.com', 'Vadodara'),
(3, 'Priya', 'priya@gmail.com', 'Ahmedabad'),
(4, 'Aman', 'aman@gmail.com', 'Rajkot'),
(5, 'Neha', 'neha@gmail.com', 'Bharuch'),
(6, 'Karan', 'karan@gmail.com', 'Navsari');

-- show all customer details
select * from Customer;

-- Update customer's address
update Customer
set Address = 'Katargam, Surat'
where CustomerID = 1;

-- delete a customer using CustomerID
-- customer 6 has no orders , so it can be deleted.
delete from Customer
where CustomerID = 6;

-- display customers whose name is Alice
select * from Customer
where `Name` = 'Alice';

-- 2. ORDERS TABLE
create table Orders(
OrderID int primary key,
CustomerID int,
OrderDate date,
TotalAmount decimal(10,2),
foreign key (CustomerID) references Customer (CustomerID)
);

-- inserting data
insert into Orders values
(101, 1, '2026-12-02', 2500.00),
(102, 2, '2026-11-29', 1800.00),
(103, 3, '2026-11-24', 3200.00),
(104, 1, '2026-11-19', 950.00 ),
(105, 4, '2026-11-09', 4200.00),
(106, 5, '2026-12-03', 700.00);

-- show all orders
select * from Orders;

-- retrive all orders made by a specific customer (CustomerID 1)
select * from Orders
where CustomerID = 1;

-- update an order's total amount
update Orders
set TotalAmount = 2600.00
where OrderID = 101;

-- Delete an order using OrderID
-- Order 106 has no order details, so it can be deleted
delete from Orders 
where OrderID = 106;

-- retrieve orders placed in the last 30 days
select * from Orders
where OrderDate >= '2026-11-04';

-- find heighest lowest and average order amount
select 
 max(TotalAmount) as HighestOrderAmount,
 min(TotalAmount) as LowestOrderAmount,
 AVG(TotalAmount) as AverageOrderAmount
from Orders;

-- 3. Products Table
create table Products(
ProductID int primary key ,
ProductName varchar(100),
Price decimal(10,2),
Stock int
);

-- inserting data 
insert into Products values
(1, 'Laptop', 55000.00, 10),
(2, 'Keyboard', 850.00, 25),
(3, 'Mouse', 500.00, 40),
(4, 'Headphones', 1800.00, 15),
(5, 'Monitor', 12000.00, 8),
(6, 'USB Cable', 150.00, 0);

-- show all products sorted by price in descending order
select * from Products
order by Price desc;

-- update the price of a specific products
update Products
set Price = 900.00
where ProductID = 2;

-- delete a product if it is out of stock
-- product 6 has stock 0 and is not used in OrderDetails.
delete from Products
where ProductID = 6 and Stock = 0;

-- retrieve products with price between 500 and 2000
select * from Products
where Price between 500 and 2000;

-- find the most expensive and cheapest product prices
select 
max(Price) as HighestPrice,
min(Price) as LowestPrice
from Products;

-- 4. ORDER DETAILS TABLE
create table OrderDetails(
OrderDetailID int primary key,
OrderID int,
ProductID int,
Quantity int,
SubTotal decimal(10,2),
foreign key (OrderID) references Orders(OrderID),
foreign key (ProductID) references Products(ProductID)
);

insert into OrderDetails values
(1, 101, 1, 1, 55000.00),
(2, 101, 2, 2, 1700.00),
(3, 102, 3, 2, 1000.00),
(4, 103, 4, 1, 1800.00),
(5, 104, 2, 1, 900.00),
(6, 105, 5, 1, 12000.00),
(7, 105, 3, 3, 1500.00);

-- show all order details
select * from OrderDetails;

-- retrieve order details for a specific order (OrderID 101)
select * from OrderDetails
where OrderID = 101;

-- calculate total revenue from all order details
select sum(SubTotal) as TotalRevenue
from OrderDetails;

-- retrieve the top 3 most ordered products
select 
	Products.ProductID,
    Products.ProductName,
    sum(OrderDetails.Quantity) as TotalQuantityOrdered
from OrderDetails
join Products
ON OrderDetails.ProductID = Products.ProductID
group by Products.ProductID, Products.ProductName
order by TotalQuantityOrdered desc
limit 3;

-- count how many order-detail records contain a specific product (ProductID 2)
select count(*) as TimesProductWasSold
from OrderDetails
where ProductID = 2;








	







