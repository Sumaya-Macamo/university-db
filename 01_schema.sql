-- ----- UNIVERSITY MANAGEMENT SYSTEM ---- ----

create schema university_management_system;

use university_management_system;

create table Department (
department_id int primary key auto_increment,
department_name varchar(100) not null unique, 
department_building varchar(50),
head_instructor_id int null 
);

create table Program (
program_id int primary key auto_increment,
program_name varchar(100) not null,
degree_level varchar (20) not null
			 check (degree_level in ('Bachelor', 'Master', 'PhD')),
duration_semesters int not null check (duration_semesters > 0),			 
total_credits int not null check (total_credits > 0), 
department_id int not null, 
foreign key (department_id) references Department(department_id)
);

create table Instructor (
instructor_id int primary key auto_increment,
first_name varchar(50) not null,
last_name varchar(50) not null, 
email varchar(100) not null unique, 
phone_number varchar(20),
hire_date date not null,
department_id int not null,
foreign key (department_id) references Department(department_id)
);

alter table Department
	add constraint fk_dept_head
	foreign key (head_instructor_id) references Instructor(instructor_id);

create table Student (
student_id int primary key auto_increment, 
firsr_name varchar(50) not null, 
last_name varchar(50) not null,
date_of_birth date not null,
gender varchar(10), 
email varchar(100) not null unique, 
phone_number varchar(20),
address varchar(200),
enrollment_date date not null, 
program_id int not null,
foreign key (program_id) references Program(program_id)
);

alter table Student rename column firsr_name to first_name;

use university_management_system;

create table Course (
course_id int primary key auto_increment,
course_name varchar(100) not null,
description text,
credits int not null check (credits between 1 and 15),
department_id int not null,
foreign key (department_id) references Department(department_id)
);

create table Classroom (
room_id int primary key auto_increment,
building varchar(50) not null, 
room_number varchar(10) not null,
capacity int not null check (capacity > 0),
room_type varchar(20) check (room_type in ('Lecture Hall', 'Lab', 'Seminar')),
unique (building, room_number)
);

CREATE TABLE Course_Offering (
offering_id  int primary key auto_increment,
course_id int not null,
instructor_id int not null,
room_id int not null,
semester varchar(10) not null check (semester in ('Winter','Summer')),
year int not null,
schedule varchar(50),
max_capacity int not null check (max_capacity > 0),
foreign key (course_id) references Course(course_id),
foreign key (instructor_id) references Instructor(instructor_id),
foreign key(room_id) references Classroom(room_id),
unique (course_id, semester, year, instructor_id)
);

create table Enrollment (
enrollment_id int primary key auto_increment,
student_id int not null, 
offering_id int not null, 
enrollment_date date not null, 
grade decimal(3,1) check (grade between 1.0 and 5.0), -- German scale, 1.0 being the best
status varchar(15) not null default 'enrolled'
	   check (status in ('enrolled', 'completed', 'withdrawn')),
foreign key (student_id) references Student(student_id),
foreign key (offering_id) references Course_Offering(offering_id),
unique (student_id, offering_id)
);

CREATE TABLE Payment (
payment_id int primary key auto_increment,
student_id int not null,
amount decimal(8,2) not null check (amount > 0),
payment_date date not null,
semester varchar(10) not null check (semester in ('Winter','Summer')),
year int not null,
method varchar(20) not null 
       check (method in ('card','bank transfer','cash')),
status varchar(10) not null default 'pending'
       check (status in ('paid','pending','failed')),
foreign key (student_id) references Student(student_id)
);