create database employee;
use employee;
create table Departments (
department_id int,
department_name varchar(100)
);
create table Location (
location_id int,
location varchar(30)
);
create table employees (
employee_id int,
employee_name varchar (50),
gender enum ('M','F'),
age int,
hire_date date,
designation varchar (100),
department_id int,
location_id int,
salary decimal (10.2)
);

alter table employees add email varchar(100);
alter table employees modify designation varchar(200);
alter table employees drop column age;
alter table employees rename column hire_date to data_of_joining;

rename table departments to departments_info;
rename table location to locations;
truncate table employees;
drop table employees;
drop database employee;

create database employee;
use employee;
create table departments (
department_id int primary key,
department_name varchar(100) not null unique
);

create table locations (
location_id int auto_increment primary key,
location varchar(100) not null unique
);

create table employees (
employee_id int auto_increment primary key,
employee_name varchar(50) not null,
gender enum ('M','F') not null,
age int check (age >= 18),
hire_date date default (current_date),
designation varchar (100),
department_id int,
location_id int,
salary decimal (10.2),
foreign key (department_id) references departments (department_id),
foreign key (location_id) references locations (location_id)
);
