
# School Management Database

## Project Overview
The School Management Database is a relational database designed to manage school operations, including student records, teachers, classes, subjects, enrollments, examinations, and academic results.

## Database Name
`school_management_db`

## Database Technology
- MySQL 8.0+
- SQL
- 

## Database Tables

1. **students** – Stores student personal information and admission details.
2. **teachers** – Stores teacher information.
3. **classes** – Stores class details and assigned class teachers.
4. **subjects** – Stores subjects offered by the school.
5. **enrollments** – Manages student class registrations.
6. **class_subjects** – Connects classes, subjects, and teachers.
7. **examinations** – Stores examination information.
8. **results** – Records students' examination marks and grades.

## Features

- Student registration and record management.
- Teacher information management.
- Class and subject management.
- Student enrollment tracking.
- Examination management.
- Recording and tracking academic results.
- Primary key and foreign key relationships.
- Data integrity constraints.
- Database indexing for improved query performance.

## Installation and Setup

### 1. Install MySQL
Install MySQL Server or MySQL Workbench.

### 2. Create the Database
Open MySQL Workbench and execute the SQL file:

`answer.sql`

### 3. Verify Database Creation

Run:

```sql
SHOW DATABASES;
USE school_management_db;
SHOW TABLES;
```

### 4. View Student Records

```sql
SELECT * FROM students;
```

## Database Relationships

- One teacher can manage multiple classes.
- One class can have multiple students.
- One student can enroll in different classes over time.
- One subject can be taught in different classes.
- One teacher can teach multiple subjects.
- Students can have multiple examination results.

## Project Structure

```text
school-management-db/
│
├── answer.sql
└── README.md
```

## Author
Khalid Abdikarim Khalif

## License
This project is developed for educational and academic purposes.
