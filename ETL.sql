create database ecomm;
use ecomm;
create table products
(product_id int primary key auto_increment,
product_name varchar(100),
description varchar(200),
price float,
stock_qty int,
category varchar(50));

create table users
(users_id int primary key auto_increment,
username varchar(50),
email varchar(50),
address varchar(100),
password varchar(50));


create table orders 
(order_id int primary key auto_increment,
user_id int,
order_date date,
total_amt float,
email varchar(50),
foreign key (user_id) references users(users_id));


create table payments
(pay_id int primary key auto_increment,
order_id int,
payment_method varchar(50),
pay_date date,
amount float,
constraint foreign key (order_id) references orders(order_id));

create table reviews 
(review_id int primary key auto_increment,
product_id int,
user_id int,
rating int,
review_text varchar(100),
constraint foreign key (product_id) references products(product_id),
constraint foreign key (user_id) references users(users_id));

use ecomm;
drop table reviews;
drop table payments;
drop table orders;
drop tables users;
drop table products;

