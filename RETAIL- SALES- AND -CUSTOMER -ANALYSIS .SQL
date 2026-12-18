create database retail_sales_db;
use retail_sales_db;

select database();

create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50),
gender varchar(10),
email varchar(100)
);
desc customers;

rename table customer to customers;
alter table customers modify city varchar(50);

create table products(
product_id int primary key,
product_name varchar(100),
category varchar(50),
price decimal(10,2)
);
desc products;

create table orders(
order_id int primary key,
customer_id int,
ord_date date,
status varchar(30),
foreign key (customer_id) references customers(customer_id)
);
desc orders;

show create table orders;
show create table customers;
show create table products;
show create table order_details;
show create table payments;

create table order_details(
order_id int,
product_id int,
quantity int,
primary key(order_id, product_id),
foreign key(order_id) references orders(order_id),
foreign key(product_id) references products(product_id)
);
desc order_details;

create table payments(
payment_id int primary key,
order_id int,
amount decimal(10,2),
payment_mode varchar(30),
foreign key(order_id) references orders(order_id)
);
desc payments;
show tables;

INSERT INTO Customers VALUES
(1, 'Arun', 'Bangalore', 'Male', 'arun@gmail.com'),
(2, 'Priya', 'Chennai', 'Female', 'priya@gmail.com'),
(3, 'Rahul', 'Hyderabad', 'Male', 'rahul@gmail.com'),
(4, 'Sneha', 'Mumbai', 'Female', 'sneha@gmail.com'),
(5, 'Kiran', 'Bangalore', 'Male', 'kiran@gmail.com'),
(6, 'Divya', 'Pune', 'Female', 'divya@gmail.com'),
(7, 'Manoj', 'Chennai', 'Male', 'manoj@gmail.com'),
(8, 'Anitha', 'Mumbai', 'Female', 'anitha@gmail.com'),
(9, 'Vijay', 'Delhi', 'Male', 'vijay@gmail.com'),
(10, 'Meena', 'Bangalore', 'Female', 'meena@gmail.com');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Keyboard', 'Accessories', 1500),
(105, 'Office Chair', 'Furniture', 8000),
(106, 'Table', 'Furniture', 12000),
(107, 'Smart Watch', 'Electronics', 5000),
(108, 'Mouse', 'Accessories', 800);

INSERT INTO Orders VALUES
(1001, 1, '2026-01-05', 'Delivered'),
(1002, 2, '2026-01-10', 'Delivered'),
(1003, 3, '2026-02-02', 'Pending'),
(1004, 4, '2026-02-15', 'Delivered'),
(1005, 5, '2026-03-01', 'Cancelled'),
(1006, 6, '2026-03-12', 'Delivered'),
(1007, 1, '2026-04-05', 'Delivered'),
(1008, 7, '2026-04-15', 'Pending'),
(1009, 8, '2026-05-10', 'Delivered'),
(1010, 9, '2026-05-20', 'Delivered'),
(1011, 10, '2026-06-01', 'Pending'),
(1012, 2, '2026-06-15', 'Delivered');

INSERT INTO Order_Details VALUES
(1001, 101, 1),
(1001, 103, 2),
(1002, 102, 1),
(1002, 108, 2),
(1003, 105, 1),
(1004, 106, 1),
(1004, 104, 2),
(1005, 107, 1),
(1006, 101, 1),
(1007, 102, 2),
(1007, 103, 1),
(1008, 105, 2),
(1009, 104, 3),
(1010, 108, 2),
(1011, 107, 1),
(1012, 106, 1);

INSERT INTO Payments VALUES
(501, 1001, 59000, 'UPI'),
(502, 1002, 21600, 'Card'),
(503, 1003, 8000, 'Cash'),
(504, 1004, 15000, 'UPI'),
(505, 1005, 5000, 'Card'),
(506, 1006, 55000, 'Net Banking'),
(507, 1007, 42000, 'UPI'),
(508, 1008, 16000, 'Cash'),
(509, 1009, 4500, 'Card'),
(510, 1010, 1600, 'UPI'),
(511, 1011, 5000, 'Cash'),
(512, 1012, 12000, 'Net Banking');

select * from customers;
select * from products;
select * from orders;
select * from order_details;
select * from payments;

select sum(price*quantity) as total_sales_revenue from products p 
join order_details od on p.product_id=od.product_id;

select sum(price*quantity) as total_revenue from products p join order_details od 
on p.product_id=od.product_id join orders o on
od.order_id=o.order_id where status="delivered";

select status, count(*) as total_orders from orders group by status;

select city, count(*) as total_customers from customers group by city;

select product_name, price from products order by price desc limit 1;

select product_name, price from products order by price desc limit 1 offset 1;

select product_name, sum(quantity) as total_quantity from products p join order_details od on 
p.product_id=od.product_id  group by product_name;

select product_name, sum(price*quantity) as total_revenue from
products p join order_details od on p.product_id=
od.product_id group by product_name;

select customer_name, count(order_id) as total_orders from 
customers c join orders o on c.customer_id=o.customer_id
group by customer_name;

select customer_name from customers c left join orders o 
on c.customer_id=o.customer_id where o.customer_id is null;

select payment_mode, sum(amount) as total_amount from
 payments group by payment_mode;

select customer_name from customers where customer_id in
(select customer_id from orders);

select product_name,price from products 
where price>(select avg(price) from products);

select product_name, price from products where price=(select max(price) from products);

with expensive_products as (select product_name, price from products
where price>10000)
select * from expensive_products;
 
with customer_orders as (select customer_id, count(order_id) as
total_orders from orders group by customer_id)
select * from customer_orders;

with category_name as (select product_name, price, category from products where category="electronics")
select * from category_name;

select product_name, price, row_number() over (order by price desc) as rownumber, 
rank() over (order by price desc) as rank_number, 
dense_rank() over (order by price desc) as dense_number from products;

create view customer_details as select customer_name, city from customers;
select * from customer_details;

create view expensive_products as select product_name, price from
products where price>10000;
select * from expensive_products;

create view delivered_orders as select order_id, customer_id, status from orders where status="delivered";
select * from delivered_orders;

delimiter $$
create procedure get_customers()
begin
select customer_name, city from customers;
end $$
delimiter ; 
call get_customers();

delimiter $$
create procedure get_delivered_orders()
begin
select order_id, customer_id, ord_date from orders where status="delivered";
end $$
delimiter ;
call get_delivered_orders();

drop procedure get_delivered_orders;

delimiter $$
create procedure get_delivered_orders()
begin
select order_id, customer_id, ord_date from orders where status="delivered";
end $$
delimiter ;
call get_delivered_orders();

delimiter $$
create procedure get_products_by_category(in category_name varchar(50))
begin
select * from products where category=category_name;
end $$
delimiter ;
call get_products_by_category("accessories");
drop procedure get_products_by_category;

delimiter $$
create procedure get_products_by_category(in category_name varchar(50))
begin
select * from products where category=category_name;
end $$
delimiter ;
call get_products_by_category("ELECTRONICS");

delimiter $$
create function calculate_discount(price decimal(10,2))
returns decimal(10,2)
deterministic
begin
return price*0.10;
end $$
delimiter ;
select calculate_discount(1000);

delimiter $$
create function calculate_gst(price decimal(10,2))
returns decimal(10,2)
deterministic
begin
return price*0.18;
end $$
delimiter ;
select calculate_gst(1000);

delimiter $$
create function calculate_total(price decimal(10,2))
returns decimal (10,2)
deterministic
begin
return price+(price*0.18);
end $$
delimiter ;
select calculate_total(1000);

drop function calculate_total;

delimiter $$
create function calculate_total(price decimal(10,2))
returns decimal (10,2)
deterministic
begin
return price+(price*0.18);
end $$
delimiter ;
select calculate_total(1000);


delimiter $$
create function get_product_price(p_product_id int)
returns decimal(10,2)
deterministic
reads sql data
begin
declare product_price decimal(10,2);
select price into product_price from products where product_id=p_product_id;
return product_price;
end $$
delimiter ;
select get_product_price(101);

DELIMITER $$
CREATE TRIGGER check_product_price
BEFORE INSERT ON Products
FOR EACH ROW
BEGIN
    IF NEW.price < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Price cannot be negative';
    END IF;
END $$
DELIMITER ;
insert into products values
(110, "USB cable", "accessories", -100);

CREATE TABLE product_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    action_type VARCHAR(30),
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    log_time DATETIME
);

DELIMITER $$
CREATE TRIGGER after_product_insert
AFTER INSERT ON Products
FOR EACH ROW
BEGIN
    INSERT INTO product_logs
    (product_id, action_type, old_price, new_price, log_time)
    VALUES
    (NEW.product_id, 'INSERT', NULL, NEW.price, NOW());
END $$
DELIMITER ;
insert into products values
(109, "USB cable", "accessories",500);
select * from product_logs;

dELIMITER $$

CREATE TRIGGER after_product_update
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    INSERT INTO product_logs
    (product_id, action_type, old_price, new_price, log_time)
    VALUES
    (NEW.product_id, 'UPDATE', OLD.price, NEW.price, NOW());
END $$

DELIMITER ;

UPDATE Products
SET price = 600
WHERE product_id = 109;
select * from product_logs;

create index idx_product_name on products(product_name);
show index from products;

create index idx_customer_email on customers(email);
show index from customers;

create index idx_city_gender on customers (city, gender);
show index from customers;

--end--

