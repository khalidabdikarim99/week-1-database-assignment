CREATE DATABASE IF NOT EXISTS school_management_db;
USE school_management_db;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_number VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other'),
    email VARCHAR(120) UNIQUE,
    phone VARCHAR(20)
);

CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    hire_date DATE
);

CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL,
    academic_year YEAR NOT NULL,
    class_teacher_id INT,
    FOREIGN KEY (class_teacher_id)
        REFERENCES teachers(teacher_id)
        ON DELETE SET NULL,
    UNIQUE (class_name, academic_year)
);

CREATE TABLE subjects (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL UNIQUE,
    subject_code VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    class_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE,
    FOREIGN KEY (class_id)
        REFERENCES classes(class_id),
    UNIQUE (student_id, class_id)
);

CREATE TABLE class_subjects (
    class_subject_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id INT NOT NULL,
    subject_id INT NOT NULL,
    teacher_id INT NOT NULL,
    FOREIGN KEY (class_id)
        REFERENCES classes(class_id)
        ON DELETE CASCADE,
    FOREIGN KEY (subject_id)
        REFERENCES subjects(subject_id),
    FOREIGN KEY (teacher_id)
        REFERENCES teachers(teacher_id),
    UNIQUE (class_id, subject_id)
);

CREATE TABLE examinations (
    examination_id INT AUTO_INCREMENT PRIMARY KEY,
    examination_name VARCHAR(100) NOT NULL,
    academic_year YEAR NOT NULL,
    term ENUM('Term 1', 'Term 2', 'Term 3') NOT NULL,
    examination_date DATE
);

CREATE TABLE results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    examination_id INT NOT NULL,
    class_subject_id INT NOT NULL,
    marks DECIMAL(5,2) NOT NULL CHECK (marks >= 0 AND marks <= 100),
    grade VARCHAR(2),
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE,
    FOREIGN KEY (examination_id)
        REFERENCES examinations(examination_id)
        ON DELETE CASCADE,
    FOREIGN KEY (class_subject_id)
        REFERENCES class_subjects(class_subject_id),
    UNIQUE (student_id, examination_id, class_subject_id)
);

CREATE INDEX idx_enrollments_class
ON enrollments(class_id);

CREATE INDEX idx_results_student
ON results(student_id);

CREATE INDEX idx_results_exam
ON results(examination_id);
