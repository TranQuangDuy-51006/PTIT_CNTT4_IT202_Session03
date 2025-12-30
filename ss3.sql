-- Bài 1
CREATE DATABASE Session03_Bai1;
USE Session03_Bai1;

CREATE TABLE Student (
    student_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
('SV001', 'Nguyen Van A', '2003-05-12', 'a@gmail.com'),
('SV002', 'Tran Thi B', '2003-08-20', 'b@gmail.com'),
('SV003', 'Le Van C', '2002-11-02', 'c@gmail.com');

SELECT * FROM Student;
SELECT student_id, full_name FROM Student;


-- Bài 2
CREATE DATABASE Session03_Bai2;
USE Session03_Bai2;

CREATE TABLE Student (
    student_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
('SV001', 'Nguyen Van A', '2003-05-12', 'a@gmail.com'),
('SV002', 'Tran Thi B', '2003-08-20', 'b@gmail.com'),
('SV003', 'Le Van C', '2002-11-02', 'c@gmail.com');

UPDATE Student
SET email = 'sv003_new@gmail.com'
WHERE student_id = 'SV003';

UPDATE Student
SET date_of_birth = '2003-09-15'
WHERE student_id = 'SV002';

DELETE FROM Student
WHERE student_id = 'SV001';

-- Bài 3
CREATE DATABASE Session03_Bai3;
USE Session03_Bai3;

CREATE TABLE Subject (
    subject_id CHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
('MH001', 'Co so du lieu', 3),
('MH002', 'Lap trinh C', 4),
('MH003', 'Cau truc du lieu', 3);

UPDATE Subject
SET credit = 5
WHERE subject_id = 'MH002';

UPDATE Subject
SET subject_name = 'Cau truc du lieu va giai thuat'
WHERE subject_id = 'MH003';

SELECT * FROM Subject;


-- Bài 4
CREATE DATABASE Session03_Bai4;
USE Session03_Bai4;

CREATE TABLE Student (
    student_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Subject (
    subject_id CHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

CREATE TABLE Enrollment (
    student_id CHAR(10),
    subject_id CHAR(10),
    enroll_date DATE NOT NULL,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Student VALUES
('SV001', 'Nguyen Van A', '2003-05-12', 'a@gmail.com'),
('SV002', 'Tran Thi B', '2003-08-20', 'b@gmail.com'),
('SV003', 'Le Van C', '2002-11-02', 'c@gmail.com');

INSERT INTO Subject VALUES
('MH001', 'Co so du lieu', 3),
('MH002', 'Lap trinh C', 4),
('MH003', 'Cau truc du lieu', 3);

INSERT INTO Enrollment VALUES
('SV002', 'MH001', '2025-03-01'),
('SV002', 'MH002', '2025-03-01'),
('SV003', 'MH001', '2025-03-02'),
('SV003', 'MH003', '2025-03-02');

SELECT * FROM Enrollment WHERE student_id = 'SV002';


-- Bài 5
CREATE DATABASE Session03_Bai5;
USE Session03_Bai5;

CREATE TABLE Student (
    student_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Subject (
    subject_id CHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

CREATE TABLE Score (
    student_id CHAR(10),
    subject_id CHAR(10),
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Student VALUES
('SV001', 'Nguyen Van A', '2003-05-12', 'a@gmail.com'),
('SV002', 'Tran Thi B', '2003-08-20', 'b@gmail.com'),
('SV003', 'Le Van C', '2002-11-02', 'c@gmail.com');

INSERT INTO Subject VALUES
('MH001', 'Co so du lieu', 3),
('MH002', 'Lap trinh C', 4),
('MH003', 'Cau truc du lieu', 3);

INSERT INTO Score VALUES
('SV002', 'MH001', 7.5, 8.0),
('SV002', 'MH002', 6.5, 7.0),
('SV003', 'MH001', 8.0, 9.0),
('SV003', 'MH003', 7.0, 8.5);

UPDATE Score
SET final_score = 8.5
WHERE student_id = 'SV002' AND subject_id = 'MH002';

SELECT * FROM Score WHERE final_score >= 8;


-- Bài 6
CREATE DATABASE Session03_Bai6;
USE Session03_Bai6;

CREATE TABLE student (
    stuId CHAR(10) PRIMARY KEY,
    stuName VARCHAR(150) NOT NULL,
    date DATE NOT NULL
);

CREATE TABLE subject (
    subjectId CHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0)
);

CREATE TABLE enrollment (
    stuId CHAR(10),
    subject_id CHAR(10),
    enrollment_date DATE NOT NULL,
    PRIMARY KEY (stuId, subject_id),
    FOREIGN KEY (stuId) REFERENCES student(stuId),
    FOREIGN KEY (subject_id) REFERENCES subject(subjectId)
);

CREATE TABLE score (
    stuId CHAR(10),
    subject_id CHAR(10),
    process_score DECIMAL(4,2),
    final_score DECIMAL(4,2),
    PRIMARY KEY (stuId, subject_id),
    FOREIGN KEY (stuId) REFERENCES student(stuId),
    FOREIGN KEY (subject_id) REFERENCES subject(subjectId)
);

INSERT INTO student VALUES ('HS1001', 'Nguyen Thanh Nam', '2006-05-15');

INSERT INTO subject VALUES
('MH001', 'Co so du lieu', 3),
('MH002', 'Lap trinh C', 4);

INSERT INTO enrollment VALUES
('HS1001', 'MH001', '2025-03-01'),
('HS1001', 'MH002', '2025-03-01');

INSERT INTO score VALUES
('HS1001', 'MH001', 7.5, 8.0),
('HS1001', 'MH002', 8.0, 8.5);

UPDATE score
SET process_score = 8.5, final_score = 9.0
WHERE stuId = 'HS1001' AND subject_id = 'MH002';

DELETE FROM enrollment
WHERE stuId = 'HS1001' AND subject_id = 'MH001';

SELECT 
    student.stuId,
    student.stuName,
    subject.subject_name,
    score.process_score,
    score.final_score
FROM student, score, subject
WHERE student.stuId = score.stuId
AND score.subject_id = subject.subjectId;
