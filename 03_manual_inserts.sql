use university_management_system;

insert into Student (first_name, last_name, date_of_birth, gender, email, phone_number, address, enrollment_date, program_id)
values
('Emma',       'Wagner',    '2004-03-12', 'F', 'emma.wagner@student.edu',       '+49 152 000021', 'Leipzig',  '2026-10-01', 1),       -- B.Sc. Computer Science
('Mohammed',   'Aziz',      '2003-08-29', 'M', 'mohammed.aziz@student.edu',     '+49 152 000022', 'Berlin',   '2025-10-01', 1),
('Valentina',  'Moretti',   '2003-12-07', 'F', 'valentina.moretti@student.edu', '+49 152 000023', 'Munich',   '2025-10-01', 1),
('Piotr',      'Zielinski', '2004-05-21', 'M', 'piotr.zielinski@student.edu',   '+49 152 000024', 'Berlin',   '2026-10-01', 1),
('Zainab',     'Bello',     '2002-10-15', 'F', 'zainab.bello@student.edu',      '+49 152 000025', 'Hamburg',  '2025-10-01', 1),
('Leon',       'Hoffmann',  '2004-01-04', 'M', 'leon.hoffmann@student.edu',     '+49 152 000026', 'Dresden',  '2026-10-01', 1),
('Camila',     'Reyes',     '2000-09-26', 'F', 'camila.reyes@student.edu',      '+49 152 000027', 'Berlin',   '2025-10-01', 2),       -- M.Sc. Data Science
('Arjun',      'Mehta',     '1999-11-18', 'M', 'arjun.mehta@student.edu',       '+49 152 000028', 'Potsdam',  '2026-10-01', 2),
('Nadia',      'Petrova',   '2001-02-14', 'F', 'nadia.petrova@student.edu',     '+49 152 000029', 'Berlin',   '2025-10-01', 2),
('Felix',      'Neumann',   '2003-06-03', 'M', 'felix.neumann@student.edu',     '+49 152 000030', 'Berlin',   '2025-10-01', 3),       -- B.Sc. Mathematics
('Lucia',      'Fernandez', '2004-07-30', 'F', 'lucia.fernandez@student.edu',   '+49 152 000031', 'Munich',   '2026-10-01', 3),
('Kwame',      'Mensah',    '2002-04-09', 'M', 'kwame.mensah@student.edu',      '+49 152 000032', 'Leipzig',  '2025-10-01', 3),
('Sophie',     'Laurent',   '2003-11-22', 'F', 'sophie.laurent@student.edu',    '+49 152 000033', 'Berlin',   '2025-10-01', 4),       -- B.A. Business Administration
('Emre',       'Demir',     '2004-09-17', 'M', 'emre.demir@student.edu',        '+49 152 000034', 'Hamburg',  '2026-10-01', 4),
('Anja',       'Johansson', '2002-03-05', 'F', 'anja.johansson@student.edu',    '+49 152 000035', 'Berlin',   '2025-10-01', 4),
('Marco',      'Bianchi',   '2003-10-10', 'M', 'marco.bianchi@student.edu',     '+49 152 000036', 'Potsdam',  '2025-10-01', 4),
('Mei',        'Chen',      '2000-12-28', 'F', 'mei.chen@student.edu',          '+49 152 000037', 'Berlin',   '2025-10-01', 5),        -- M.Sc. Applied Mathematics
('Ivan',       'Volkov',    '2001-08-13', 'M', 'ivan.volkov@student.edu',       '+49 152 000038', 'Dresden',  '2026-10-01', 5),
('Laura',      'Schneider', '1999-05-06', 'F', 'laura.schneider@student.edu',   '+49 152 000039', 'Berlin',   '2025-10-01', 6),        -- M.Sc. Management
('Hassan',     'Rahimi',    '2000-03-31', 'M', 'hassan.rahimi@student.edu',     '+49 152 000040', 'Berlin',   '2026-10-01', 6);

select min(student_id), max(student_id) 
from Student 
where student_id > 20;

select * from Student;

insert into Payment (student_id, amount, payment_date, semester, year, method, status) 
values
(21, 350.00, '2026-09-25', 'Winter', 2026, 'card',          'paid'),
(22, 350.00, '2026-09-18', 'Winter', 2026, 'card',          'paid'),
(23, 350.00, '2026-09-28', 'Winter', 2026, 'bank transfer', 'pending'),
(25, 350.00, '2026-09-20', 'Winter', 2026, 'bank transfer', 'paid'),
(27, 350.00, '2026-09-17', 'Winter', 2026, 'card',          'paid'),
(28, 350.00, '2026-09-26', 'Winter', 2026, 'bank transfer', 'paid'),
(29, 350.00, '2026-09-22', 'Winter', 2026, 'bank transfer', 'paid'),
(30, 350.00, '2026-09-19', 'Winter', 2026, 'cash',          'paid'),
(32, 350.00, '2026-09-21', 'Winter', 2026, 'card',          'paid'),
(33, 350.00, '2026-09-16', 'Winter', 2026, 'bank transfer', 'paid'),
(34, 350.00, '2026-09-27', 'Winter', 2026, 'card',          'paid'),
(35, 350.00, '2026-09-23', 'Winter', 2026, 'card',          'paid'),
(36, 350.00, '2026-09-29', 'Winter', 2026, 'cash',          'pending'),
(37, 350.00, '2026-09-18', 'Winter', 2026, 'bank transfer', 'paid'),
(39, 350.00, '2026-09-20', 'Winter', 2026, 'card',          'paid');

insert into Enrollment (student_id, offering_id, enrollment_date, status) 
values 
(21, 13, '2026-10-02', 'enrolled'),   
(21, 14, '2026-10-02', 'enrolled'),   
(22,  9, '2026-10-01', 'enrolled'),   
(22, 10, '2026-10-01', 'enrolled'),   
(23,  9, '2026-10-02', 'enrolled'),
(25, 10, '2026-10-02', 'enrolled'),
(27,  9, '2026-10-01', 'enrolled'),
(28,  9, '2026-10-03', 'enrolled'),
(29,  9, '2026-10-01', 'enrolled'),
(30, 14, '2026-10-02', 'enrolled'),
(32, 14, '2026-10-02', 'enrolled'),
(33, 12, '2026-10-01', 'enrolled'),   
(34, 12, '2026-10-03', 'enrolled'),
(35, 12, '2026-10-02', 'enrolled'),
(37, 14, '2026-10-01', 'enrolled'),
(39, 12, '2026-10-01', 'enrolled');

select * from Enrollment;