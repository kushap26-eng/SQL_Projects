create database data_digger;
use data_digger;

create table customers(
customer_id int primary key,
customer_name varchar(50),
Email varchar(100),
Address varchar(200)
);

create table orders(
order_id int primary key,
customer_id int,
order_date date not null,
total_amount decimal(10,2),
foreign key (customer_id) references customers(customer_id) on delete cascade
);

create table products(
product_id int primary key,
product_name varchar(100),
price decimal(10,2),
stock int not null
);


create table order_details(
order_detail_id int primary key,
order_id int,
product_id int,
quantity int,
sub_total decimal(10,2),
foreign key (order_id) references orders(order_id) on delete cascade,
foreign key (product_id) references products(product_id) on delete cascade
);


-- customer table queries
-- 1. insert 5 sample customer details into customer table
insert into customers values 
(1,'Kusha', 'kusha04@example.com', '101 deshna Apartment, Ahmedabad'),
(2,'Yash', 'yash@example.com','203 SG highway,Ahmedabad'),
(3,'Isha', 'isha05@example.com','303 linking road, Mumbai'),
(4,'Heer', 'heer23@example.com', '408 koramangala Bengaluru'),
(5,'Raavi', 'raavi@example.com','506 Park street Kolalata');


-- 2. Retrive all customer details
select * from customers; 

 -- 3. Update a cutomer's address
 update customers
 set address = '999 CG road Ahmedabad'
 where customer_id = 2;

 
 -- 4. delete a cutomer using theiw customer id
 delete from customers
 where customer_id = 5;

 -- 5. Display all customers whose name is yash
 select * from customers where customer_name = 'Yash';
 
 
-- Order table queries
-- 1. insert values in order table
insert into orders values 
(101,1,curdate() - interval 5 day, 1500),
(102,2,curdate() - interval 12 day, 3200),
(103,1,curdate() - interval 25 day, 850),
(104,3,curdate() - interval 45 day, 4500),
(105,4,curdate() - interval 2 day, 1200);


-- 2.retrive all orders made by specific customer id
select * from orders;


-- 3. update an order's total amount
update orders
set total_amount = 1750
where order_id = 101;


-- 4. Delete an order using its orderid
delete from orders
where order_id = 104;


-- 5. Retrive orders placed in the last 30 days
select * from orders where order_date >= curdate() - interval 30 day;

-- 6. Retrive the highest, lowest and average order amount using aggregate functions
select 
max(total_amount) as Highest_order_amount,
min(total_amount) as lowest_order_amount,
avg(total_amount) as avg_order_amount 
from orders;


-- product table queries 
-- 1. insert values in product table 
insert into products values 
(1001, 'Wireless Mouse',650,25),
(1002,'Mechanical Keyboard',1800,15),
(1003,'USB-C Hub', 1200,0),
(1004,'27-inch Monitor',14500,8),
(1005,'Laptop Stand',450,30);


-- 2. Retrive all products sorted by price in deescending order
select * from products order by price desc;

-- 3. Update the price of a specific product
update products 
set price = 1950
where product_id = 1002;

select * from products;

-- 4. delete a product if it's out of stock
set sql_safe_updates = 0;
delete from products 
where stock = 0 ;

select * from products;


-- 5. Retrive products whose price is between ₹500 and ₹2000
select * from products
where price between 500 and 2000;


-- 6. Retrive the most expensive and cheapest product using max() and min()
select * from products
where price = (select max(price) from products)
or price = (select min(price) from products);


-- Order Detail table queries
-- 1. insert values into order detail table
insert into order_details values
(111,101,1001,2,1300),
(112,101,1005,1,450),
(113,102,1002,1,1950),
(114,103,1001,1,650),
(115,105,1004,1,14500);


-- 2. Retrive all order details for a specific order
select * from order_details where order_id = 101;


-- 3. Calculate the total revenue generated from all orders using sum()
select order_detail_id, (sub_total) as total_revenue from order_details;


-- 4. Retrive the top 3 most ordered products
select product_id,sum(quantity) as total_quantity_ordered
from order_details group by product_id order by total_quantity_ordered desc limit 3;

-- 5. Count how many times a specific product has been sold using count()
select product_id,count(*) as Times_sold from order_details
where product_id = 1001 group by product_id;



