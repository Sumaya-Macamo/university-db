use university_management_system;

load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/departments.csv' 
into table Department
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(department_id, department_name, department_building, head_instructor_id);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/programs.csv' 
into table Program
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(program_id, program_name, degree_level, duration_semesters, total_credits, department_id);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/instructors.csv' 
into table Instructor
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(instructor_id, first_name, last_name, email, phone_number, hire_date, department_id);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/students.csv' 
into table Student
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(student_id, first_name, last_name, date_of_birth, gender, email, phone_number, address, enrollment_date, program_id);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/courses.csv' 
into table Course
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(course_id, course_name, description, credits, department_id);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/classrooms.csv' 
into table Classroom
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(room_id, building, room_number, capacity, room_type);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/course_offerings.csv' 
into table Course_Offering
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(offering_id, course_id, instructor_id, room_id, semester, year, schedule, max_capacity);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/enrollments.csv' 
into table Enrollment
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(enrollment_id, student_id, offering_id, enrollment_date, grade, status);


load data local infile 'C:/Users/Sumaya Macamo/Desktop/university_project/data/payments.csv' 
into table Payment
FIELDS terminated by ',' 
ENCLOSED BY '"'
lines terminated by '\n' 
ignore 1 rows
(payment_id, student_id, amount, payment_date, semester, year, method, status);

-- --- Checking if the files were loaded 
select 'Department' as tbl, count(*) as row_count from Department
union all select 'Program', count(*) from Program
union all select 'Instructor', count(*) from Instructor
union all select 'Student', count(*) from Student
union all select 'Course', count(*) from Course
union all select 'Classroom', count(*) from Classroom
union all select 'Course_Offering', count(*) from Course_Offering
union all select 'Enrollment', count(*) from Enrollment
union all select 'Payment', count(*) from Payment;

select * from Student;
select * from Course;

