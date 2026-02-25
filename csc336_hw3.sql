DROP DATABASE IF EXISTS university;
CREATE DATABASE university;
USE university;

CREATE table student(
	studentID INT PRIMARY KEY,
	firstName VARCHAR(50),
	lastName VARCHAR(50),
	graduate_year INT,
	major VARCHAR(50),
	GPA DOUBLE,
	email VARCHAR(255)
);

CREATE table course(
	courseID INT PRIMARY KEY,
	name VARCHAR(50),
	session VARCHAR(50),
	creditCount INT,
	instructorName VARCHAR(50),
	departmentID INT
);

CREATE table Enrollments(
	eID INT PRIMARY KEY, -- enrollment ID
	sID INT, -- student ID foreign key
	cID INT, -- course ID foreign key
	grade VARCHAR(2), -- e.g. A, B+, C-, F
	year INT,
	datetimeEnrolled DATETIME
);

INSERT INTO student (studentID, firstName, lastName, graduate_year, major, GPA, email)
VALUES 
(101, 'Adam', 'West', 2026, 'Computer Science', 2.2, 'a.west@university.edu'),
(102, 'Bob', 'Marley', 2025, 'Electrical Engineering', 3.7, 'b.marley@university.edu'),
(103, 'Zohran', 'Mamdani', 2027, 'Mathematics', 4.0, 'z.mamdani@university.edu');

INSERT INTO course (courseID, name, session, creditCount, instructorName, departmentID)
VALUES
(103, 'Intro to CS', 'Fall', 3, 'Ada Lovelace', 100),
(104, 'Discrete Math', 'Spring', 4, 'Donald Knuth', 100),
(201, 'Chemistry I', 'Spring', 4, 'Walter White', 101);

INSERT INTO Enrollments (eID, sID, cID, grade, year, datetimeEnrolled)
VALUES
(1, 101, 103, 'A+', 2025, '2025-10-25'),
(2, 101, 103, 'F', 2024, '2024-03-25'),
(3, 103, 104, 'A', 2024, '2024-10-25');

SELECT * FROM student;
SELECT * FROM course;
SELECT * FROM Enrollments;

SELECT student.firstName, student.lastName, Enrollments.cID, course.name
FROM student
INNER JOIN Enrollments
ON student.studentID = Enrollments.sID
INNER JOIN course
ON Enrollments.cID = course.courseID;

SELECT course.courseID, course.name, student.firstName, student.lastName
FROM course
LEFT JOIN Enrollments -- a left join is used because we want all courses, even empty ones
ON course.courseID = Enrollments.cID
LEFT JOIN student
ON Enrollments.sID = student.studentID;