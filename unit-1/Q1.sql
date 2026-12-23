CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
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
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id),
    course_id INT REFERENCES Course(course_id),
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'Mechanical'),
(3, 'Electrical');

INSERT INTO Student VALUES
(101, 'Aman', 'aman@example.com', 1),
(102, 'Riya', 'riya@example.com', 1);

INSERT INTO Faculty VALUES
(1, 'Mr Sharma', 1),
(2, 'Ms Verma', 2);

INSERT INTO Course VALUES
(201, 'DBMS', 1),
(202, 'Java', 1);

INSERT INTO Enrollment VALUES
(101, 201, 'A'),
(102, 202, 'A+');

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;