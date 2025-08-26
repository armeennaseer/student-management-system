CREATE DATABASE StudentManagementSystem;
USE StudentManagementSystem;
CREATE TABLE Departments(
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);
CREATE TABLE Teachers(
    TeacherID INT PRIMARY KEY,
    TeacherName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20),
    DeptID INT FOREIGN KEY REFERENCES Departments(DeptID)
);
CREATE TABLE Students(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M','F')),
    DOB DATE,
    Email VARCHAR(100),
    Phone VARCHAR(20),
    DeptID INT FOREIGN KEY REFERENCES Departments(DeptID)
);

CREATE TABLE Courses(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    Credits INT CHECK (Credits > 0),
    DeptID INT FOREIGN KEY REFERENCES Departments(DeptID)
);
CREATE TABLE Enrollments(
    EnrollmentID INT PRIMARY KEY,
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
    EnrollmentDate DATE DEFAULT GETDATE(),
    Grade CHAR(2) NULL
);

INSERT INTO Departments (DeptID,DeptName, Location)
VALUES
(1,'Computer Science', 'Building A'),
(2,'Mathematics', 'Building B'),
(3,'Physics', 'Building C'),
(4,'pharmacy','Building D'),
(5,'MLT','Building E');

INSERT INTO Teachers (TeacherID,TeacherName, Email, Phone, DeptID)
VALUES
(04,'Ali Khan', 'ali.khan@uni.edu', '03001234567', 1),
(68,'Sara Malik', 'sara.malik@uni.edu', '03007654321', 2),
(01,'John Doe', 'john.doe@uni.edu', '03009876543', 3),
(067,'Daniyal','daniyal345@uni.edu','03247848199',4),
(987,'Ahmad Khan','ahmad345@uni.edu','03347865889',5);

INSERT INTO Students ( StudentID,StudentName, Gender, DOB, Email, Phone, DeptID)
VALUES
(89,'Ahmed Raza', 'M', '2001-05-12', 'ahmed.raza@student.com', '03001112222', 1),
(45,'Fatima Noor', 'F', '2002-07-19', 'fatima.noor@student.com', '03003334444', 2),
(34,'Usman Ali', 'M', '2000-12-02', 'usman.ali@student.com', '03005556666',3),
(56,'Armin Fatima','F','2005-03-15','arminfatima2@student.com','03345678906',4),
(47,'Ayesha Afzaal','F','2005-12-04','ayesha23@student.com','03246578199',5);



INSERT INTO Courses (CourseID,CourseName, Credits, DeptID)
VALUES
(303,'Database Systems', 3, 1),
(209,'Linear Algebra', 4, 2),
(124,'Applied physics', 3, 3),
(100,'islamic studies',2,4),
(111,'object oriented programming',3,5);


INSERT INTO Enrollments (EnrollmentID,StudentID, CourseID,EnrollmentDate, Grade)
VALUES
(001,89,303,'2020-05-03','A'),
(002,45,209,'2021-12-09','B'),
(003,34,124,'2023-07-16','A'),
(004,56,100,'2024-05-18', NULL),
(005,47,111,'2025-06-12','A+');

SELECT s.StudentName, s.Gender, d.DeptName
FROM Students s
JOIN Departments d ON s.DeptID = d.DeptID;

SELECT s.StudentName, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID;


SELECT d.DeptName, COUNT(s.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Students s ON d.DeptID = s.DeptID
GROUP BY d.DeptName;









