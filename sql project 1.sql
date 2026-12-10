drop schema elearningdb;
create database if not exists elearningdb;
use elearningdb;
create table if not exists learners(
learner_id  int Primary Key auto_increment,
full_name varchar(100) not null,
country varchar(20)  not null
);
create table if not exists courses(
course_id int Primary Key auto_increment,
course_name varchar(100) not null,
category varchar(120) not null,
unit_price decimal(10,2) not null
);
create table if not exists  purchases(
purchase_id int Primary Key auto_increment,
learner_id int not null,
course_id int not null,
quantity int not null,
purchase_date date not null,
CONSTRAINT fk_purchases_learner
        FOREIGN KEY (learner_id) REFERENCES learners(learner_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_purchases_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);
INSERT INTO learners (full_name, country) VALUES
('Ananya Nair', 'India'),
('Liam Carter', 'United States'),
('Mei Chen', 'Singapore'),
('Lucas Silva', 'Brazil'),
('Sofia Kowalski', 'Germany');

INSERT INTO courses (course_name, category, unit_price) VALUES
('SQL', 'Beginner', 2500.00),
('Python', 'Data Science', 4500.00),
('Power BI', 'Business Intelligence', 3800.00),
('Machine Learning', 'AI & ML', 6500.00),
('Cloud Data', 'Cloud Engineering', 5500.00); 

INSERT INTO purchases (learner_id, course_id, quantity, purchase_date) VALUES
(1, 1, 2, '2026-09-10'),
(1, 2, 3, '2026-09-18'),
(2, 3, 2, '2026-09-22'),
(2, 4, 2, '2026-10-05'),
(3, 2, 2, '2026-10-12'),
(4, 1, 1, '2026-10-19'),
(5, 3, 3, '2026-10-27');

select sum(unit_price) total_amount from courses;

select l.full_name as leaners_name ,c.course_name,c.category as category ,p.quantity as quantity,
round(p.quantity * c.unit_price ) as total_amount ,p.purchase_date
from purchases p
inner join  courses c on c.course_id = p.course_id
inner join learners l on l.learner_id = p.learner_id
order by total_amount desc
;
select l.full_name as leaners_name,l.country,
round(p.quantity * c.unit_price ) as total_amount
from purchases p
inner join  courses c on c.course_id = p.course_id
inner join learners l on l.learner_id = p.learner_id
group by l.full_name,l.country,total_amount;

select c.course_name,p.quantity,p.purchase_date from purchases p
left join  courses c on c.course_id = p.course_id
group by c.course_name,p.quantity,p.purchase_date
order by p.quantity desc
limit 3;

select c.category,count(distinct p.learner_id) unique_learners,sum(p.quantity * c.unit_price )  total_revamue from purchases p
inner join  courses c on c.course_id = p.course_id 
group by c.category
order by sum(p.quantity * c.unit_price ) desc;

select l.full_name leaners_name ,
count(distinct c.category) category_count
from purchases p
inner join  courses c on c.course_id = p.course_id
inner join learners l on l.learner_id = p.learner_id
group by  l.learner_id ,l.full_name
having count(distinct c.category) > 1
order by category_count desc ,leaners_name asc;

select c.course_id,c.course_name from courses c
left join  purchases p on c.course_id=p.course_id
where p.course_id  is null;

select l.full_name,sum(c.unit_price*p.quantity ) total_sep from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on c.course_id =p.course_id
group by l.full_name;

with len_tol_sep as (
	select l.full_name,sum(c.unit_price*p.quantity ) total_sep from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on c.course_id =p.course_id
group by l.full_name )
select full_name, total_sep from len_tol_sep
where  total_sep > (select avg(total_sep) from len_tol_sep) 
;

SELECT * 
FROM courses 
WHERE unit_price > (
    SELECT MIN(unit_price) 
    FROM courses 
    WHERE category = 'Beginner'
);

select l.country ,avg(c.unit_price*p.quantity ) avg_sep from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on c.course_id =p.course_id
group by l.country;

with len_tol_sep as (
	select l.full_name,sum(c.unit_price*p.quantity ) total_sep ,l.country from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on c.course_id =p.course_id
group by l.learner_id, l.full_name, l.country  )
SELECT 
    full_name,
    country,
    total_sep,
    AVG(total_sep) OVER (PARTITION BY country) AS avg_sep
FROM len_tol_sep
ORDER BY country, total_sep DESC;

with len_tal_sep as (
	select l.full_name,sum(c.unit_price*p.quantity ) total_sep from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on c.course_id =p.course_id
group by l.full_name
having total_sep > 10000)
select * from len_tal_sep;


with len_tal_sep as (
	select l.full_name,sum(c.unit_price*p.quantity ) total_sep from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on c.course_id =p.course_id
group by l.full_name)
SELECT full_name, total_sep,
       CASE
           WHEN total_sep >= 15000 THEN 'High'
           WHEN total_sep  between 8000 and 15000 THEN 'Medium'
           ELSE 'Low'
       END AS total_spending
FROM len_tal_sep
limit 0,1000;


select c.course_name,ifnull(cast(p.purchase_date  as char), 0) as all_purchase from purchases p
right join courses c on c.course_id =p.course_id
group by c.course_id,c.course_name,p.purchase_date;


CREATE OR REPLACE VIEW category_performance_view AS
SELECT 
    c.category,
    COALESCE(SUM(c.unit_price * p.quantity), 0) AS total_revenue,
    COUNT(p.purchase_id) AS number_of_purchases,
    COALESCE(AVG(c.unit_price * p.quantity), 0) AS avg_revenue_per_purchase
FROM courses c
LEFT JOIN purchases p ON c.course_id = p.course_id
GROUP BY c.category;

select * from category_performance_view;