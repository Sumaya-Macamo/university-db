<img width="2992" height="2000" alt="image" src="https://github.com/user-attachments/assets/0bd6fb45-bca3-4475-be92-ce114eb7d243" /># University Management System (SQL)

Relational database for students, instructors, courses, course offerings, enrollments and payments, built in MySQL.

## Files
- `01_schema.sql`: creates the database and all 9 tables with constraints
- `02_load_data.sql`: loads the sample data from the CSV files in `data/`
- `03_manual_inserts.sql`: extra students, payments and enrollments added with INSERT
- `04_demo_queries.sql`: the queries shown in the demo
- `data/`: the CSV files
- `University_ER_diagram.png`: the ER diagram

## How to run
Run the scripts in this order: 01, 02, 03, then 04.
Before running 02, change the file paths to where you saved the `data` folder.
The MySQL server needs `local_infile` enabled for the CSV import to work.

## Video demonstration
https://youtu.be/MVW7yZeZnII
