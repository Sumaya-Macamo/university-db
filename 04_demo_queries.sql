use university_management_system;

-- ---------- 1. INSERT: enroll a student who has no courses yet ----------
insert into Enrollment (student_id, offering_id, enrollment_date, status)
values (24, 13, CURDATE(), 'enrolled');

-- Check the new row
select * from Enrollment where student_id = 24;


-- ---------- 2. UPDATE: record the grade and mark the course completed ----------
update Enrollment
set grade = 2.0, status = 'completed'
where student_id = 24 and offering_id = 13;

select * from Enrollment where student_id = 24;


-- ---------- 3. DELETE: remove that enrollment again ----------
delete 
from Enrollment
where student_id = 24 and offering_id = 13;

select * from Enrollment where student_id = 24;


-- ---------- 4. CONSTRAINTS: rejection of bad data ----------

-- CHECK constraint: grade must be between 1.0 and 5.0
insert into Enrollment (student_id, offering_id, enrollment_date, grade, status)
values (24, 13, CURDATE(), 7.0, 'completed');

-- FOREIGN KEY constraint: offering 999 does not exist
insert into Enrollment (student_id, offering_id, enrollment_date, status)
values (24, 999, CURDATE(), 'enrolled'); 		


-- ---------- 5. JOIN: students with their program and department ----------
select s.first_name, s.last_name, p.program_name, d.department_name
from Student s
join Program p on s.program_id = p.program_id
join Department d on p.department_id = d.department_id
order by d.department_name, s.last_name;


-- ---------- 6. JOIN: course schedule with instructor and room ----------
select c.course_name, i.last_name as instructor, cl.building, cl.room_number,
       o.semester, o.year, o.schedule
from Course_Offering o
join Course c on o.course_id = c.course_id
join Instructor i on o.instructor_id = i.instructor_id
join Classroom cl on o.room_id = cl.room_id
order by o.year, o.semester;


-- ---------- 7. AGGREGATION: average grade per course ----------
select c.course_name, round(avg(e.grade), 2) as avg_grade, count(*) as graded_students
from Enrollment e
join Course_Offering o on e.offering_id = o.offering_id
join Course c on o.course_id = c.course_id
where e.grade is not null
group by c.course_name
order by avg_grade;


-- ---------- 8. AGGREGATION + HAVING: offerings with more than 5 students ----------
select c.course_name, o.semester, o.year, count(e.enrollment_id) as enrolled
from Course_Offering o
join Course c on o.course_id = c.course_id
join Enrollment e on e.offering_id = o.offering_id
GROUP by o.offering_id, c.course_name, o.semester, o.year
having count(e.enrollment_id) > 5;


-- ---------- 9. AGGREGATION: revenue per semester ----------
select semester, year, sum(amount) as revenue, count(*) AS payments
from Payment
where status = 'paid'
group by semester, year
order by year, semester;


-- ---------- 10. LEFT JOIN: students who have not paid for Winter 2026 ----------
select s.student_id, s.first_name, s.last_name
from Student s
left join Payment p on p.student_id = s.student_id and p.semester = 'Winter' and p.year = 2026
where p.payment_id is null;


-- ---------- 11. TRANSACTION: undoing mistakes with ROLLBACK ----------
use university_management_system;
start transaction;

update Payment 
set status = 'failed' 
where semester = 'Winter' and year = 2026;

select status, count(*) as payments 
from Payment 
where semester = 'Winter' and year = 2026 
group by status;

rollback;

select status, count(*) as payments 
from Payment 
where semester = 'Winter' and year = 2026 
group by status;





