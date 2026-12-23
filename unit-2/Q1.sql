CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL
);

CREATE TABLE Job (
    job_id INT PRIMARY KEY,
    company_id INT REFERENCES Company(company_id),
    job_title VARCHAR(100),
    salary NUMERIC(10,2)
);

CREATE TABLE Application (
    application_id INT PRIMARY KEY,
    student_id INT REFERENCES Student(student_id),
    job_id INT REFERENCES Job(job_id),
    application_date DATE,
    UNIQUE (student_id, job_id)
);

CREATE TABLE Interview (
    interview_id INT PRIMARY KEY,
    application_id INT REFERENCES Application(application_id),
    interview_date DATE,
    result VARCHAR(20)
);

INSERT INTO Department VALUES (1, 'CSE');

INSERT INTO Student VALUES
(101, 'Aman', 1),
(102, 'Riya', 1);

INSERT INTO Company VALUES
(1, 'ABC Technologies'),
(2, 'XYZ Solutions');

INSERT INTO Job VALUES
(201, 1, 'Java Developer', 400000),
(202, 2, 'Web Developer', 350000);

INSERT INTO Application VALUES
(1, 101, 201, CURRENT_DATE),
(2, 102, 202, CURRENT_DATE);

INSERT INTO Interview VALUES
(1, 1, CURRENT_DATE, 'Selected'),
(2, 2, CURRENT_DATE, 'Pending');

SELECT s.student_name, c.company_name,
       j.job_title, a.application_date
FROM Application a
JOIN Student s ON a.student_id = s.student_id
JOIN Job j ON a.job_id = j.job_id
JOIN Company c ON j.company_id = c.company_id;

SELECT s.student_name, i.result
FROM Interview i
JOIN Application a ON i.application_id = a.application_id
JOIN Student s ON a.student_id = s.student_id;
