DROP DATABASE IF EXISTS UniversityDB;
CREATE DATABASE UniversityDB;
USE UniversityDB;

-- ===== TABLES =====
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- ===== DATA =====
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students VALUES
(1,  'John',  'Doe',     'john.doe@email.com',    '2000-01-15', '2022-08-01'),
(2,  'Jane',  'Smith',   'jane.smith@email.com',  '1999-05-25', '2021-08-01'),
(3,  'Riya',  'Patel',   'riya.patel@email.com',  '2004-03-10', '2023-08-01'),
(4,  'Amit',  'Shah',    'amit.shah@email.com',   '2003-07-21', '2023-08-01'),
(5,  'Neha',  'Joshi',   'neha.joshi@email.com',  '2004-11-02', '2023-08-01'),
(6,  'Karan', 'Mehta',   'karan.mehta@email.com', '2005-01-30', '2024-08-01'),
(7,  'Pooja', 'Desai',   'pooja.desai@email.com', '2005-06-18', '2024-08-01'),
(8,  'Raj',   'Vora',    'raj.vora@email.com',    '2004-09-09', '2024-08-01'),
(9,  'Meera', 'Trivedi', 'meera.t@email.com',     '2006-02-14', '2025-08-01'),
(10, 'Dev',   'Bhatt',   'dev.bhatt@email.com',   '2006-04-05', '2025-08-01'),
(11, 'Isha',  'Pandya',  'isha.pandya@email.com', '2006-12-12', '2025-08-01'),
(12, 'Om',    'Raval',   'om.raval@email.com',    '2007-08-08', '2026-08-01');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures',     2, 4),
(103, 'Linear Algebra',      2, 3),
(104, 'Python Programming',  1, 4);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 75000),
(2, 'Bob',   'Lee',     'bob.lee@univ.com',       2, 68000),
(3, 'Carol', 'White',   'carol.white@univ.com',   1, 82000);

INSERT INTO Enrollments VALUES
(1,  1,  101, '2022-08-01'),
(2,  2,  102, '2021-08-01'),
(3,  2,  101, '2021-08-01'),
(4,  3,  101, '2023-08-01'),
(5,  4,  101, '2023-08-01'),
(6,  5,  101, '2023-08-01'),
(7,  6,  101, '2024-08-01'),
(8,  7,  101, '2024-08-01'),
(9,  8,  101, '2024-08-01'),
(10, 9,  101, '2025-08-01'),
(11, 10, 101, '2025-08-01'),
(12, 11, 101, '2025-08-01'),
(13, 1,  102, '2022-08-01'),
(14, 3,  103, '2023-08-01');

-- CRUD OPERATIONS
-- CREATE
INSERT INTO Departments VALUES (3, 'Physics');
INSERT INTO Students VALUES (13, 'Vivek', 'Ramani', 'ramani@email.com', '2006-09-08', '2026-08-05');
INSERT INTO Courses VALUES (105, 'Mechanics', 3, 3);
INSERT INTO Instructors VALUES (4, 'Test', 'Teacher', 'test.t@univ.com', 3, 50000);
INSERT INTO Enrollments VALUES (15, 13, 105, '2026-08-05');

-- READ
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

-- UPDATE
UPDATE Departments SET DepartmentName = 'Applied Physics' WHERE DepartmentID = 3;
UPDATE Students SET Email = 'vivek@email.com' WHERE StudentID = 13;
UPDATE Courses SET Credits = 4 WHERE CourseID = 105;
UPDATE Instructors SET Salary = 55000 WHERE InstructorID = 4;
UPDATE Enrollments SET EnrollmentDate = '2026-09-01' WHERE EnrollmentID = 15;

-- DELETE (child tables first)
DELETE FROM Enrollments WHERE EnrollmentID = 15;
DELETE FROM Instructors WHERE InstructorID = 4;
DELETE FROM Courses WHERE CourseID = 105;
DELETE FROM Students WHERE StudentID = 13;
DELETE FROM Departments WHERE DepartmentID = 3;

-- Students enrolled after 2022
SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- Mathematics courses (limit 5)
SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- Courses with more than 5 students
SELECT c.CourseName, COUNT(e.StudentID)AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID ,c.CourseName
HAVING COUNT(e.StudentID)>5;

-- Students enrolled in both courses
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID   
JOIN Courses c ON c.CourseID = e.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- Students enrolled in either course
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- Average credits of all courses
SELECT AVG(Credits)AS TotalCredits
FROM Courses;

-- Maximum salary in Computer Science
SELECT MAX(i.Salary)AS MaxSalary
FROM Instructors i
JOIN Departments d ON I.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- Number of students in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- INNER JOIN: students and their courses          
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;

-- All students and their courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

-- Students in courses having more than 10 students
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- Year from EnrollmentDate
SELECT StudentID, FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- Instructor full name
SELECT InstructorID,CONCAT(FirstName,' ',LastName)AS FullName
FROM Instructors;

-- running total
SELECT CourseID, TotalStudents,
       SUM(TotalStudents) OVER (ORDER BY CourseID) AS RunningTotal
FROM (
    SELECT CourseID, COUNT(StudentID) AS TotalStudents
    FROM Enrollments
    GROUP BY CourseID
) AS CourseCount;

-- Label students as Senior or Junior
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;