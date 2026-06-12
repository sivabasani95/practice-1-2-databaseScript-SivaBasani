
CREATE DATABASE school_database;
USE school_database;

START TRANSACTION;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS teachers;

CREATE TABLE teachers (
                          teacher_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                          teacher_name VARCHAR(50) NOT NULL,
                          subject VARCHAR(50) NOT NULL
);

CREATE TABLE students (
                          student_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                          student_name VARCHAR(50) NOT NULL,
                          grade_level INT NOT NULL
);

CREATE TABLE enrollments (
                             enrollment_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                             teacher_id INT NOT NULL,
                             student_id INT NOT NULL,
                             enrollment_date DATE NOT NULL,

                             FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id),
                             FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO teachers (teacher_name, subject)
VALUES
    ('Mrs. Smith', 'Math'),
    ('Mr. Johnson', 'Science'),
    ('Ms. Davis', 'English');

INSERT INTO students (student_name, grade_level)
VALUES
    ('Alice', 9),
    ('Bob', 10),
    ('Charlie', 9),
    ('Emma', 11);

INSERT INTO enrollments (teacher_id, student_id, enrollment_date)
VALUES
    (1, 1, '2026-06-01'),
    (1, 2, '2026-06-01'),
    (2, 3, '2026-06-02'),
    (3, 4, '2026-06-03');

COMMIT;

SELECT * FROM teachers;
SELECT * FROM students;
SELECT * FROM enrollments;