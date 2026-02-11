CREATE DATABASE University_Course_Management_System;
USE University_Course_Management_System;

-- 1. Students Table
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    major VARCHAR(100),
    enrollment_year INT CHECK (enrollment_year >= 2000)
);

-- 2. Courses Table
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits INT DEFAULT 3 CHECK (credits > 0),
    department VARCHAR(100)
);

-- 3. Instructors Table
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(100)
);

-- 4. Sections Table (has foreign keys → courses, instructors)
CREATE TABLE sections (
    section_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    instructor_id INT,
    semester VARCHAR(20) CHECK (semester IN ('Spring', 'Summer', 'Fall', 'Winter')),
    year INT,
    room VARCHAR(50),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 5. Enrollments Table (has foreign keys → students, sections)
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    section_id INT,
    grade DECIMAL(3,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (section_id) REFERENCES sections(section_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Students
INSERT INTO students (name, major, enrollment_year) VALUES
('Alice Johnson', 'Computer Science', 2022),
('Bob Smith', 'Information Technology', 2021),
('Charlie Brown', 'Mathematics', 2023),
('David Miller', 'Computer Science', 2023),
('Eva Green', 'Physics', 2022),
('Frank White', 'Chemistry', 2021),
('Grace Lee', 'Computer Science', 2023),
('Hannah Adams', 'Biology', 2022),
('Ian Clark', 'Information Technology', 2023),
('Julia Harris', 'Computer Science', 2021),
('Kevin Moore', 'Physics', 2022),
('Laura Scott', 'Computer Science', 2024),
('Michael King', 'Mathematics', 2021),
('Nina Patel', 'Computer Science', 2023),
('Oscar Reed', 'Biology', 2022);

-- Courses
INSERT INTO courses (course_name, credits, department) VALUES
('Database Systems', 3, 'Computer Science'),
('Operating Systems', 4, 'Computer Science'),
('Data Structures', 3, 'Computer Science'),
('Networking Fundamentals', 3, 'Information Technology'),
('Algorithms', 3, 'Computer Science'),
('Linear Algebra', 3, 'Mathematics'),
('Quantum Mechanics', 4, 'Physics'),
('Organic Chemistry', 3, 'Chemistry'),
('Machine Learning', 3, 'Computer Science'),
('Biostatistics', 3, 'Biology'),
('Software Engineering', 3, 'Computer Science'),
('Artificial Intelligence', 4, 'Computer Science'),
('Cloud Computing', 3, 'Information Technology'),
('Database Security', 3, 'Computer Science'),
('Web Development', 3, 'Computer Science');

-- Instructors
INSERT INTO instructors (name, department) VALUES
('Dr. Alice Carter', 'Computer Science'),
('Dr. Brian Hughes', 'Computer Science'),
('Dr. Carol Evans', 'Information Technology'),
('Dr. Daniel Foster', 'Mathematics'),
('Dr. Emily Stone', 'Physics'),
('Dr. Frank Lewis', 'Chemistry'),
('Dr. George Taylor', 'Computer Science'),
('Dr. Helen Morgan', 'Biology'),
('Dr. Ian Baker', 'Computer Science'),
('Dr. Jessica Lane', 'Computer Science'),
('Dr. Kevin Turner', 'Information Technology'),
('Dr. Laura Reed', 'Computer Science'),
('Dr. Michael Brown', 'Physics'),
('Dr. Nancy Green', 'Computer Science'),
('Dr. Olivia Adams', 'Computer Science');

-- Sections
INSERT INTO sections (course_id, instructor_id, semester, year, room) VALUES
(1, 1, 'Fall', 2023, 'CS101'),
(2, 2, 'Fall', 2023, 'CS102'),
(3, 7, 'Spring', 2024, 'CS103'),
(4, 3, 'Fall', 2023, 'IT101'),
(5, 1, 'Fall', 2023, 'CS104'),
(6, 4, 'Fall', 2023, 'MTH101'),
(7, 5, 'Fall', 2023, 'PHY101'),
(8, 6, 'Spring', 2024, 'CHM101'),
(9, 9, 'Fall', 2023, 'CS105'),
(10, 8, 'Fall', 2023, 'BIO101'),
(11, 10, 'Fall', 2023, 'CS106'),
(12, 12, 'Spring', 2024, 'CS107'),
(13, 11, 'Fall', 2023, 'IT102'),
(14, 13, 'Fall', 2023, 'CS108'),
(15, 14, 'Fall', 2023, 'CS109');

-- Enrollments
INSERT INTO enrollments (student_id, section_id, grade) VALUES
(1, 1, 3.8),
(2, 4, 3.4),
(3, 6, 3.2),
(4, 1, 3.9),
(5, 7, 3.1),
(6, 8, 2.9),
(7, 2, 3.7),
(8, 10, 3.5),
(9, 13, 3.0),
(10, 11, 3.8),
(11, 7, 3.4),
(12, 5, 3.9),
(13, 6, 3.3),
(14, 9, 4.0),
(15, 10, 3.2);











-- 1.	List all students enrolled in the "Computer Science" department courses.

SELECT DISTINCT s.name AS student_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN sections sec ON e.section_id = sec.section_id
JOIN courses c ON sec.course_id = c.course_id
WHERE c.department = 'Computer Science';

-- 2.	Find the average grade per course.
SELECT c.course_name, AVG(e.grade) AS avg_grade
FROM enrollments e
JOIN sections sec ON e.section_id = sec.section_id
JOIN courses c ON sec.course_id = c.course_id
GROUP BY c.course_name;

-- 3.	Count the number of students taught by each instructor.
SELECT i.name AS instructor_name, COUNT(DISTINCT e.student_id) AS student_count
FROM instructors i
JOIN sections sec ON i.instructor_id = sec.instructor_id
JOIN enrollments e ON sec.section_id = e.section_id
GROUP BY i.instructor_id, i.name;

-- 4.	List all courses offered in the 'Fall 2024' semester.
SELECT DISTINCT c.course_name
FROM courses c
JOIN sections sec ON c.course_id = sec.course_id
WHERE sec.semester = 'Fall' AND sec.year = 2023;

-- 5.	Find the instructor with the most sections taught.
SELECT i.name AS instructor_name, COUNT(sec.section_id) AS total_sections
FROM instructors i
JOIN sections sec ON i.instructor_id = sec.instructor_id
GROUP BY i.instructor_id, i.name
ORDER BY total_sections DESC
LIMIT 1;

-- 6.	Calculate the total number of credit hours each student is enrolled in for the current semester.
SELECT s.name AS student_name, SUM(c.credits) AS total_credit_hours
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN sections sec ON e.section_id = sec.section_id
JOIN courses c ON sec.course_id = c.course_id
WHERE sec.semester = 'Fall' AND sec.year = 2023
GROUP BY s.name;


-- 7.	Identify students who have a grade average above 3.5 (on a 4.0 scale).
SELECT s.name AS student_name, ROUND(AVG(e.grade), 2) AS gpa
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.name
HAVING AVG(e.grade) > 3.5;


-- 8.	Find courses that have no enrolled students.
SELECT c.course_name
FROM courses c
LEFT JOIN sections sec ON c.course_id = sec.course_id
LEFT JOIN enrollments e ON sec.section_id = e.section_id
WHERE e.enrollment_id IS NULL;


-- 9.	List the top 5 students with the highest overall GPA.
SELECT s.name AS student_name, ROUND(AVG(e.grade), 2) AS gpa
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.name
ORDER BY gpa DESC
LIMIT 5;


-- 10.	Show the grade distribution (number of A, B, C, etc.) for a specific course.
SELECT e.grade, COUNT(*) AS num_students
FROM enrollments e
JOIN sections sec ON e.section_id = sec.section_id
JOIN courses c ON sec.course_id = c.course_id
WHERE c.course_name = 'Database Systems'
GROUP BY e.grade
ORDER BY e.grade DESC;


