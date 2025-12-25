create database sales_analytics

use sales_analytics
 create table customers 
 (
 customer_id int primary key,
 customer_name varchar(50),
 city varchar(30),
 join_date DATE
 )
 
 create table products
 (
 product_id int primary key,
 product_name varchar(40),
 category varchar(30),
 price decimal(10,2)
 )
 
 create table orders
 (
 order_id int primary key,
 customer_id int,
 product_id int,
 order_date date,
 quantity int,
 foreign key (customer_id) references customers (customer_id),
 foreign key (product_id) references products (product_id)
 )
 
 INSERT INTO customers VALUES(1,'Amit','Mumbai','2023-01-10')
  INSERT INTO customers VALUES(2,'Sneha','Pune','2023-02-15')
   INSERT INTO customers VALUES(3,'Rahul','Delhi','2023-03-20')
    INSERT INTO customers VALUES(4,'Neha','Mumbai','2023-04-05')
 
 
 INSERT INTO products VALUES(101,'Laptop','Electronics',55000)
  INSERT INTO products VALUES(102,'Mobile','Electronics',25000)
   INSERT INTO products VALUES(103,'Headphones','Accessories',2000)
   INSERT INTO products VALUES(104,'Keyboard','Accessories',1500)
   
   INSERT INTO orders VALUES(1,1,101,'2023-05-01',1)
   INSERT INTO orders VALUES (2,1,103,'2023-05-03',2)
  INSERT INTO orders VALUES (3,2,102,'2023-05-10',1)
  INSERT INTO orders VALUES (4,3,104,'2023-06-01',3)
   INSERT INTO orders VALUES(5,4,101,'2023-06-15',1)
   
   1. Total Sales Revenue
   SELECT 
    SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;


2. City-wise Customers Count
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

3. Top Selling Products
SELECT 
    p.product_name,
    SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;
 
 4. Monthly Sales Trend
   SELECT 
    MONTH(order_date) AS month,
    SUM(o.quantity * p.price) AS monthly_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY MONTH(order_date)
ORDER BY month;

5. Customers Who Purchased More Than Once
SELECT 
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1;

6. Best Revenue Generating Product
SELECT 
    p.product_name,
    SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 1;
   