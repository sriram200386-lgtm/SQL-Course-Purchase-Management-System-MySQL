create database Project;
use project;

create table learners (
Learner_id int primary key,
full_name varchar(25),
country varchar(20)
); 
select * from learners;
insert into learners (Learner_id, full_name, country)
values (101,'Shiraa','india'),
(102,'sumo','dubai'),
(103,'maddy','india'),
(104,'sk','uk'),
(105,'kichu','india'),
(106,'veera','us');

create table courses(
course_id int primary key,
course_name varchar(25),
category varchar(25),
unit_price decimal(8,2)
);
select * from courses;
insert into courses(course_id, course_name, category, unit_price)
values(1,'python','programming',5000),
(2,'Sql','database',4500),
(3,'Machine learning','AI',6000),
(4,'excel','data analytics',4200),
(5,'powerbi','data analytics',4000);

create table purchase(
purchase_id int primary key,
course_id int,
learner_id int,
quantity decimal(8,2),
purchase_date date,

foreign key (course_id) references courses(course_id),
foreign key (learner_id) references learners(learner_id)
);
select* from purchase;
insert into purchase (purchase_id, course_id, learner_id, quantity, purchase_date)
values(1,2,101,1,'2026-01-09'),
(2,1,102,2,'2026-05-28'),
(3,3,103,2,'2025-01-21'),
(4,2,104,3,'2026-07-26'),
(5,1,105,1,'2026-08-25'),
(6,4,106,3,'2026-02-13');

-- joins
select * from purchase p inner join courses c on c.course_id= p.course_id inner join learners l on
 p.learner_id=l.Learner_id;

select full_name as learnername,course_name as coursename,category,quantity,unit_price as total_amount ,purchase_date from purchase p inner join courses c on c.course_id= p.course_id inner join learners l on
 p.learner_id=l.Learner_id order by unit_price desc;
 
 -- sunquery 

  select full_name,sum(unit_price*quantity) as total_amount  from purchase p join
 courses c on c.course_id=p.course_id inner join learners l
 on p.learner_id=l.learner_id group by full_name having sum(unit_price*quantity)  >(select avg(total_amount) from(
 select sum(unit_price*quantity) as total_amount  from purchase p join
 courses c on c.course_id=p.course_id inner join learners l on p.learner_id=l.learner_id
 group by p.learner_id) as learner_spending);
 select* from purchase;
 
 select course_name ,unit_price from courses where unit_price > any (select unit_price from courses where category='data analytics');
 select full_name,unit_price,country from purchase p join courses c
 on p.course_id=c.course_id inner join learners l on l.learner_id=p.learner_id where unit_price > (select avg(unit_price)from courses);
 
  select full_name,sum(unit_price),country as total_amount  from learners l join
 purchase p on l.learner_id=p.learner_id inner join courses c
 on p.course_id=c.course_id group by full_name,l.country having sum(unit_price)  >(select avg(total_amount) from(
 select sum(unit_price) as total_amount  from purchase p2 join
 courses c2 on c2.course_id=p2.course_id inner join learners l2 on p2.learner_id=l2.learner_id where l2.country=l.country
 group by p2.learner_id) as learner_spending);

select ifnull(course_name,null)from courses;

create view category_performance_view as
select category,sum(unit_price*quantity),count(purchase_id),avg(unit_price) from purchase p join courses c 
on c.course_id=p.course_id group by category;
select * from category_performance_view;

-- Create Database
CREATE DATABASE Project;
USE Project;

-- Create Learners Table

-- Insert Sample Learner Records

-- Create Courses Table

-- Insert Sample Course Records

-- Create Purchase Table

-- Insert Purchase Records

-- Display All Records
SELECT * FROM learners;
SELECT * FROM courses;
SELECT * FROM purchase;

-- Perform INNER JOIN to Combine Three Tables

-- Display Learner Purchase Details

-- Sort Courses by Price (Descending)

-- Calculate Total Spending of Each Learner

-- Find Learners Spending Above Average

-- Use Aggregate Functions (SUM, AVG, COUNT)

-- GROUP BY and HAVING Clause Example

-- Subquery Example

-- ANY Operator Example

-- Handle NULL Values Using IFNULL()

-- Create Category Performance View

-- Display View Results

-- End of SQL Project
