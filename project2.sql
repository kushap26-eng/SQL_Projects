create database data_transfer;
use data_transfer;

create table customers (
customer_id int primary key,
first_name varchar(50),
last_name varchar(50),
Email varchar(100),
Registration_Date date
);

insert into customers (customer_id,first_name,last_name,Email,Registration_date) values
(1,'John','Doe','john.doe@email.com','2022-03-15'),
(2,'Jane','Smith','jane.smith@email.com','2021-11-02');

select * from customers;

create table orders(
order_id int primary key,
customer_id int,
order_date date,
total_amount decimal(10,2),
foreign key (customer_id) references customers(customer_id)
);

insert into orders (order_id,customer_id,order_date,total_amount) values
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75);

select * from orders;

create table employees(
employee_id int primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
hire_date date,
salary decimal(10,2)
);


insert into employees (employee_id,first_name,last_name,department,hire_date,salary) values
(1,'Mark','Johnson','Sales','2020-01-15',50000.00),
(2,'Susan','Lee','HR','2021-03-20',55000.00);

select * from employees;

-- 1. INNER JOIN: Retrieve all orders and customer details where orders exist
select o.order_id,o.order_date,o.total_amount,c.customer_id,c.first_name,c.last_name,c.Email from orders o
inner join customers c on o.customer_id = c.customer_id;

-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any)
select c.customer_id,c.first_name,c.last_name,o.order_id,o.order_date,o.total_amount from customers c
left join orders o on c.customer_id = o.customer_id;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)
select o.order_id,o.order_date,o.total_amount,c.customer_id,c.first_name,c.last_name from customers c
right join orders o on c.customer_id = o.customer_id;

-- 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching
select c.customer_id,c.first_name,c.last_name,o.order_id,o.order_date,o.total_amount from customers c
left join orders o 
on c.customer_id = o.customer_id
union
select c.customer_id,c.first_name,c.last_name,o.order_id,o.order_date,o.total_amount from customers c
right join orders o
on c.customer_id = o.customer_id;


-- subqueries
 -- 5. Subquery to find customers who have placed orders worth more than the average amount
 select * from customers where customer_id in(select customer_id from orders where total_amount > (select avg(total_amount) from orders));
 
 -- 6. Subquery to find employees with salaries above the average salary
 select * from employees where salary > (select avg(salary) from employees);
 
-- 7. Extract the year and month from the OrderDate
 select order_id,order_date,year(order_date) as order_year,month(order_date) as order_month from orders;
 
 -- 8. Calculate the difference in days between two dates (order date and current date)
 select order_id, order_date,curdate() as currentdate,datediff(curdate(),order_date) days_elapsed
 from orders;
 
 -- 9. Format the OrderDate to a more readable format (e.g., 'DD-MMM-YYYY')
 select order_id,date_format(order_date,'%d-%b-%y') as formatted_order_date from orders;
 
 -- 10. Concatenate FirstName and LastName to form a full name
 select customer_id,concat(first_name,' ',last_name) as full_name from customers;
 
 -- 11. Replace part of a string (e.g., replace 'John' with 'Jonathan')
 select customer_id,replace(first_name,'John','Jonathan') as updated_first_name from customers;
 
 -- 12. Convert FirstName to uppercase and LastName to lowercase
 select customer_id,
 upper(first_name) as upper_first_name,
 lower(last_name) as lower_last_name
 from customers;
 
 -- 13. Trim extra spaces from the Email field
 select customer_id, trim(Email) as trimed_email from customers;
 
 -- 14. Calculate the running total of TotalAmount for each order
 select order_id,order_date,total_amount,sum(total_amount) over(order by order_date,order_id) as running_total from orders;
 
 -- 15. Rank orders based on TotalAmount using the RANK() function
 select order_id,total_amount, rank() over(order by total_amount desc) as amount_rank from orders;
 
 -- 16. Assign a discount based on TotalAmount in orders (> 1000: 10% off, > 500: 5% off)
 select order_id,total_amount,
 case
 when total_amount > 1000 then '10% off'
 when total_amount > 500 then '5% off'
 else 'No discount'
 end as dicount_eligible
 from orders;
 
 -- 17. Categorize employees' salaries as high, medium, or low
 select employee_id,first_name,last_name,salary,
 case 
 when salary >= 60000 then 'High'
 when salary >= 52000 then 'Midium'
 else 'Low'
 end as Salary_Category
 from employees;
 