CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY,
    subject_id INT REFERENCES Subject(subject_id),
    exam_date DATE NOT NULL
);

CREATE TABLE Question (
    question_id INT PRIMARY KEY,
    exam_id INT REFERENCES Exam(exam_id),
    question_text VARCHAR(255) NOT NULL,
    marks INT CHECK (marks > 0)
);

CREATE TABLE Student_Response (
    student_id INT REFERENCES Student(student_id),
    question_id INT REFERENCES Question(question_id),
    answer TEXT,
    PRIMARY KEY (student_id, question_id)
);

INSERT INTO Student VALUES
(101, 'Aman'),
(102, 'Riya');

INSERT INTO Subject VALUES
(1, 'DBMS'),
(2, 'Java');

INSERT INTO Exam VALUES
(1, 1, CURRENT_DATE),
(2, 2, CURRENT_DATE);

INSERT INTO Question VALUES
(1, 1, 'What is a primary key?', 5),
(2, 1, 'What is a foreign key?', 5),
(3, 2, 'What is a class?', 5);

INSERT INTO Student_Response VALUES
(101, 1, 'Uniquely identifies a record'),
(102, 2, 'Connects related tables');

SELECT s.student_name, q.question_text, r.answer
FROM Student_Response r
JOIN Student s ON r.student_id = s.student_id
JOIN Question q ON r.question_id = q.question_id;
