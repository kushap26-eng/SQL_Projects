show databases;
create database uni_mgmt;
use uni_mgmt;

create table departments(
department_id int primary key,
department_name varchar(50)
);

create table students(
student_id int primary key,
first_name varchar(50),
last_name varchar(50),
email varchar(100),
birth_date date,
enrollment_date date
);

create table courses(
course_id int primary key,
course_name varchar(50),
department_id int,
credits int,
foreign key (department_id) references departments(department_id)
);


create table instructors(
instructor_id int primary key,
first_name varchar(50),
last_name varchar(50),
email varchar(100),
department_id int,
salary decimal(10,2),
foreign key (department_id) references departments(department_id)
);

create table enrollments(
enrollment_id int primary key,
student_id int,
course_id int,
enrollment_date date,
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id)
);


insert into departments values
(1,'Computer Science'),
(2,'Mathematics');

insert into students values
(1,'John','Doe','john.doe@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane.smith@email.com','1999-05-25','2021-08-01');

insert into courses values
(101,'Introduction to SQL',1,3),
(102,'Data Structures',2,4);

insert into instructors values
(1,'Alice','Johnson','alice.johnson@email.com',1,85000.00),
(2,'Bob','Lee','bob.lee@email.com',2,78000.00);

insert into enrollments values
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01');

-- CRUD Operations
 --  Create(Insert)
 insert into departments values(3,'Physics');
 insert into students values(3,'Mark','Taylor','mark.taylor@email.com','2001-03-10','2023-08-15');
 insert into courses values(103,'Quantum Mechanics',3,4);
 insert into instructors values(3,'Clara','Oswald','clara.oswal@email.com',3,90000.00);
 insert into enrollments values(3,3,103,'2023-08-15');
 
 -- Read
 select * from departments;
 select * from students;
 select * from courses;
 select * from instructors;
 select * from enrollments;
 
 -- update
 update departments set department_name = 'Applied Physics' where department_id = 3;
 update students set email = 'mark.t@email.com' where student_id = 3;
 update courses set credits = 5 where course_id = 103;
 update instructors set salary = 95000.00 where instructor-id = 3;
 update enrollments set enrollment_date = '2023-09-01' where enrollment_id = 3;
 
 -- Delete
delete from enrollments where enrollment_id = 3;
delete from instructors where instructor_id = 3;
delete from courses where course_id = 103;
delete from students where student_id = 3;
delete from departments where department_id = 3;

-- 2. Retrieve students who enrolled after 2022
select * from students where year(enrollment_date) > 2022;

-- 3. Retrieve courses offered by the Mathematics department with a limit of 5 courses
select c.course_id,c.course_name,c.credits,d.department_id from courses c
join departments d on c.department_id = d.department_id
where department_name = 'Mathematics'
limit 5;

-- 4. Get the number of students enrolled in each course, filtering for courses with more than 5 students
select c.course_id,c.course_name,count(e.student_id) as student_count
from courses c
join enrollments e on c.course_id = e.course_id
group by c.course_id,c.course_name
having count(e.student_id) > 5;

-- Find students who are enrolled in both Introduction to SQL and Data Structures
select s.student_id,s.first_name,s.last_name from students s
join enrollments e on s.student_id = e.student_id
join courses c on e.course_id = c.course_id
where c.course_name in ('Introduction to SQL','Data Structures')
group by s.student_id,s.first_name,s.last_name
having count(distinct c.course_name) = 2;

-- 6. Find students who are either enrolled in Introduction to SQL or Data Structures
 select distinct s.student_id,s.first_name,s.last_name from students s
 join enrollments e on s.student_id = e.student_id
 join courses c on e.course_id = c.course_id
 where course_name in('Introduction to SQL','Data Structures');
 
 -- 7. Calculate the average number of credits for all courses
 select avg(credits) as Avg_credits from courses;
 
 -- 8. Find the maximum salary of instructors in the Computer Science department
 select max(i.salary) as max_salary
 from instructors i
 join departments d on i.department_id = d.department_id
 where d.department_name = 'Computer Science';
 
 -- 9. Count the number of students enrolled in each department
select d.department_name,count(distinct e.student_id) as enrolled_students
from departments d
left join courses c on d.department_id = c.department_id
left join enrollments e on e.course_id = c.course_id
group by d.department_name;

-- 10. INNER JOIN: Retrieve students and their corresponding courses
select s.student_id,s.first_name,s.last_name,c.course_name from students s
inner join enrollments e on s.student_id = e.student_id
inner join courses c on e.course_id = c.course_id;

-- 11. LEFT JOIN: Retrieve all students and their corresponding courses, if any
select s.student_id, s.first_name,s.last_name,c.course_name from students s
left join enrollments e on s.student_id = s.student_id
left join courses c on e.course_id = c.course_id;

-- 12. Subquery: Find students enrolled in courses that have more than 10 students
select distinct s.student_id,s.first_name,s.last_name from students s 
join enrollments e on s.student_id = e.student_id
where e.course_id in (select course_id from enrollments group by course_id having count(student_id) > 10);

-- 13. Extract the year from the EnrollmentDate of students
select student_id,first_name,last_name,year(enrollment_date) as enrollment_year from students;

-- 14. Concatenate the instructor's first and last name
 select instructor_id ,concat(first_name,' ',last_name) as full_name from instructors;
 
 -- 15. Calculate the running total of students enrolled in courses
 select enrollment_date,course_id ,count(student_id) as Daily_enrollments,
 sum(count(student_id)) over (order by enrollment_date) as Running_total
 from enrollments
 group by enrollment_date,course_id;
 
 -- 16.  Label students as 'Senior' or 'Junior' based on their year of enrollment
 select student_id,first_name,last_name,enrollment_date,
 case 
 when datediff(curdate(),enrollment_date) > (4*365) then 'Senior'
 else 'Junior'
 end as Student_status
 from students;