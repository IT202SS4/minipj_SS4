CREATE DATABASE OnlineLearningDB;
USE OnlineLearningDB;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Sessions INT CHECK (Sessions > 0)
);

CREATE TABLE Teacher (
    TeacherID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollDate DATE NOT NULL,
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    Midterm DECIMAL(3,1) CHECK (Midterm >= 0 AND Midterm <= 10),
    Final DECIMAL(3,1) CHECK (Final >= 0 AND Final <= 10),
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

INSERT INTO Student VALUES
(1,'Nguyen Van A','2002-01-01','a@student.edu'),
(2,'Tran Thi B','2002-02-02','b@student.edu'),
(3,'Le Van C','2002-03-03','c@student.edu'),
(4,'Pham Thi D','2002-04-04','d@student.edu'),
(5,'Hoang Van E','2002-05-05','e@student.edu');

INSERT INTO Course VALUES
(101,'Database','Intro to SQL',20),
(102,'Java Programming','OOP basics',25),
(103,'Web Development','HTML/CSS/JS',15),
(104,'AI Fundamentals','Machine Learning basics',30),
(105,'Networking','Computer networks',18);

INSERT INTO Teacher VALUES
(201,'Nguyen Van F','f@teacher.edu'),
(202,'Tran Thi G','g@teacher.edu'),
(203,'Le Van H','h@teacher.edu'),
(204,'Pham Thi I','i@teacher.edu'),
(205,'Hoang Van J','j@teacher.edu');

INSERT INTO Enrollment(StudentID,CourseID,EnrollDate) VALUES
(1,101,'2024-09-01'),
(2,102,'2024-09-02'),
(3,103,'2024-09-03'),
(4,104,'2024-09-04'),
(5,105,'2024-09-05');

INSERT INTO Result(StudentID,CourseID,Midterm,Final) VALUES
(1,101,8.0,9.0),
(2,102,7.5,8.0),
(3,103,6.0,7.0),
(4,104,9.0,9.5),
(5,105,5.5,6.0);

UPDATE Student SET Email='new_a@student.edu' WHERE StudentID=1;
UPDATE Course SET Description='Advanced SQL concepts' WHERE CourseID=101;
UPDATE Result SET Final=9.5 WHERE StudentID=2 AND CourseID=102;

DELETE FROM Enrollment WHERE StudentID=1 AND CourseID=999;
DELETE FROM Result WHERE StudentID=1 AND CourseID=999;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;
