-- Database basics : practical
-- You are working as a Data Analyst for an e-commerce company. Design a database with three tables:
-- 1. Customers
-- 2. Products
-- 3. Orders
-- Requirements:
-- Customer ID should be the Primary Key.
-- Product ID should be the Primary Key.
-- Order ID should be the Primary Key.
-- Customer ID in Orders should be a Foreign Key.
-- Product ID in Orders should be a Foreign Key.
-- Product price should support decimal values.
-- Customer email should not allow duplicates.

create database ecommerce;
use ecommerce;

create table customers(
customer_id int primary key auto_increment,
customer_name varchar(100) not null,
email varchar(100) unique,
phone varchar(15),
city varchar(50)
);

insert into customers (customer_name, email, phone, city) 
values ('rochitha','roch@gmail.com','9036485900','bengaluru'),
('sanjana','sanj@gmail.com','2637894055','mysuru'),
('harshitha','harshi@gmail.com','2287679344','mangaluru');


create table products(
product_id int primary key auto_increment,
product_name varchar(100) not null,
category varchar(50) ,
price decimal(10,2),
stock int
);

insert into products (product_name, category, price, stock) 
values ('laptop','electronics','55000.60','10'),
('headphones','electronics','3200.76','18'),
('office chair','furniture','4500.99','56');

create table orders(
order_id int primary key auto_increment,
customer_id int, 
product_id int,
order_date date,
quantity int,
total_amount decimal(10,2),

foreign key(customer_id) references customers(customer_id),
foreign key(product_id) references products(product_id)
);

insert into orders(customer_id, product_id, order_date, quantity, total_amount) values 
(1, 1, '2026-12-10', 1, 55000.60),
(2, 2, '2026-12-10', 2, 3005.40),
(3, 3, '2026-12-10', 5, 3600.60);

select * from customers;
select * from products;
select * from orders;
 
-- to test duplicate email:
insert into customers (customer_name, email) values ('test user','roch@gmail.com');

-- to test decimal price:
insert into products (product_name,category, price, stock) values('mouse','electronics', 799.99, 20);

-- to test invalid customer id:
insert into orders (customer_id, product_id, order_date, quantity, total_amount) 
values(99,1,'2026-12-10',1,55000.90);

