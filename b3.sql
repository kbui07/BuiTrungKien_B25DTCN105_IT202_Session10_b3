create database hospital_finance;
use hospital_finance;

create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);

create table patients (
    patient_id int primary key,
    full_name varchar(100)
);

create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10,2)
);

insert into departments values 
(1, 'noi'),
(2, 'ngoai');

insert into patients values
(1, 'patient a'),
(2, 'patient b'),
(3, 'patient c');

insert into invoices values 
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1060.00);

create view department_revenue_view as
select 
    d.dept_name,
    count(distinct i.patient_id) total_patients,
    sum(i.amount) total_revenue
from departments d
join invoices i on d.dept_id = i.dept_id
group by d.dept_name;

select * from department_revenue_view;

-- update sẽ lỗi
update department_revenue_view
set total_revenue = 9999
where dept_name = 'noi';