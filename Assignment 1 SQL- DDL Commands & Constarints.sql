CREATE DATABASE Employee;
USE EMPLOYEE;
Create table Departments(department_id int,department_name varchar(100));
desc Departments;
Create table Location (location_id int,location varchar(100));
desc Location;
Create table Employees(employee_id int,employee_name varchar(50),gender enum("M","F"),age int,
hire_date date,designation varchar(100),department_id int,location_id int,salary decimal(10,2));
desc Employees;
ALTER TABLE employees ADD COLUMN EMAIL varchar(100);
desc Employees;
ALTER TABLE EMPLOYEES modify designation varchar(200);
desc Employees;
ALTER TABLE EMPLOYEES DROP column age;
desc Employees;
alter table employees rename column hire_date to date_of_joining;
desc Employees;
rename table departments TO Departments_Info;
desc Departments_Info;
rename table Location TO Locations;
desc Locations;
truncate table employees;
desc Employees;
drop table employees;
drop database Employee;


CREATE DATABASE Employee;
USE EMPLOYEE;
Create table Departments(department_id int unique NOT NULL primary key ,department_name varchar(100)unique NOT NULL);
desc Departments;
Create table Location (location_id int auto_increment unique primary key,location varchar(100)NOT NULL UNIQUE);
desc Location;
Create table Employees(employee_id int unique primary key,employee_name varchar(50) not null ,gender enum("M","F"),age int check (age >=18),
hire_date date default(current_date()) ,designation varchar(100),department_id int,location_id int,salary decimal(10,2),
foreign key (location_id)references Location(location_id),foreign key (department_id) references Departments(department_id)); 
desc Employees;