create database capstone_project;
use capstone_project;

create table budget (
year int not null,
month int not null,
business_unit varchar(150) not null,
budgeted_revenue decimal(15,2) not null,
budgeted_expense decimal(15,2) not null
);

create table customers (
customer_id varchar(50) not null primary key,
customer_name varchar(255) not null,
segment varchar(50) not null,
join_date date not null,
region varchar(150) not null,
status varchar(20) not null
); 

create table financial_transactions (
transaction_id varchar(150) not null primary key,
transaction_date date not null,
amount decimal(15,2) not null,
account_type varchar(50) not null,
category varchar(150) not null,
business_unit varchar(150) not null,
region varchar(150) not null,
customer_id varchar(50) not null,
vendor_id varchar(50) not null,
description text not null,
valadiation_status varchar(50) not null,

constraint FK_transactions_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
constraint FK_transactions_vendors FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id)
);
create table headcount (
employee_id varchar(50) not null primary key,
employee_name varchar(255) not null,
business_unit varchar(155) not null,
join_date date not null,
status varchar(50) not null,
region varchar(150) not null,
cost_to_company decimal(15,2) not null
);

create table vendors (
vendor_id varchar(50) not null primary key,
vendor_name varchar(255) not null,
category varchar(150) not null,
region varchar(150) not null,
active varchar(20) not null
);



 
