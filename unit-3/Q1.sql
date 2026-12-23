CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 16),
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id) ON DELETE CASCADE,
    course_id INT REFERENCES Course(course_id) ON DELETE CASCADE,
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO Department (dept_id, dept_name) VALUES
(1, 'CSE'),
(2, 'Mechanical'),
(3, 'Electrical');

INSERT INTO Student (student_id, student_name, age, dept_id) VALUES
(101, 'Aman', 20, 1),
(102, 'Riya', 21, 1),
(103, 'Karan', 19, 2),
(104, 'Priya', 20, 3),
(105, 'Rahul', 22, 1),
(106, 'Neha', 19, 2),
(107, 'Vikas', 21, 3),
(108, 'Anjali', 20, 1);

INSERT INTO Faculty (faculty_id, faculty_name, dept_id) VALUES
(1, 'Sharma', 1),
(2, 'Verma', 2),
(3, 'Gupta', 3),
(4, 'Singh', 1);

INSERT INTO Course (course_id, course_name, faculty_id) VALUES
(201, 'DBMS', 1),
(202, 'Java', 4),
(203, 'Mechanics', 2),
(204, 'Circuits', 3),
(205, 'Python', 1),
(206, 'Data Structures', 4);

INSERT INTO Enrollment (student_id, course_id, grade) VALUES
(101, 201, 'A'), (101, 202, 'A'),
(102, 201, 'B'), (102, 205, 'A'),
(103, 203, 'A'), (104, 204, 'B'),
(105, 201, 'A'), (105, 206, 'A'),
(106, 203, 'B'), (107, 204, 'A'),
(108, 202, 'A'), (108, 205, 'B');


UPDATE Student
SET email = 'aman@example.com'
WHERE student_id = 101;

SELECT s.student_id, s.student_name, d.dept_name
FROM Student s
JOIN Department d ON s.dept_id = d.dept_id;

SELECT * FROM Student WHERE student_id = 108;

DELETE FROM Enrollment WHERE student_id = 108;
DELETE FROM Student WHERE student_id = 108;