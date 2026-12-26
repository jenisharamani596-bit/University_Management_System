# 🎓 University Management System

### **A MySQL Database Management Project**

---

## 📑 Table of Contents

1. [Overview](#-overview)
2. [Objectives](#-objectives)
3. [Key Features](#-key-features)
4. [Technologies Used](#️-technologies-used)
5. [Database Design](#-database-design)
6. [Database Relationships](#-database-relationships)
7. [Project Workflow](#️-project-workflow)
8. [Getting Started](#-getting-started)
9. [Query Showcase](#-query-showcase)
10. [SQL Concepts Practised](#-sql-concepts-practised)
11. [Project Structure](#-project-structure)
12. [Learning Outcomes](#-learning-outcomes)
13. [Future Improvements](#-future-improvements)
14. [Author](#-author)

---

## 📌 Overview

**University Management System** is a MySQL-based database project developed to manage and organize university information efficiently.

It stores and manages information related to departments, students, courses, instructors, and student enrollments.

The project demonstrates relational database design and practical SQL operations, including CRUD operations, JOINs, subqueries, aggregate functions, date functions, CASE statements, and window functions.

## 🎯 Objectives

- Design a structured relational database for university management.
- Store and manage student, department, course, and instructor information.
- Maintain student enrollment records.
- Establish relationships using Primary Keys and Foreign Keys.
- Retrieve information from multiple tables using JOINs.
- Perform analytical operations using SQL queries.
- Practise advanced SQL concepts.

## ✨ Key Features

| Feature | Description |
|---|---|
| 🗂️ Database Design | Five relational tables with keys and constraints |
| 👨‍🎓 Student Management | Store and retrieve student information |
| 🏢 Department Management | Manage department records |
| 📚 Course Management | Store course names and credit details |
| 👨‍🏫 Instructor Management | Maintain instructor information and salary |
| 📝 Enrollment Management | Track student course enrollments |
| 🔗 JOIN Operations | Combine information from multiple tables |
| 📊 Data Analysis | Analyse enrollments, credits, and departments |
| ⚡ Conditional Logic | Categorise students using CASE statements |
| 📈 Window Functions | Calculate cumulative running totals |

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational Database Management |
| SQL | Database creation and data analysis |
| MySQL Command Line Client | Executing SQL queries |
| VS Code | Writing and managing SQL scripts |
| Git & GitHub | Version control and project hosting |

## 🧩 Database Design

**Database Name:** `UniversityDB`

The database contains five tables:

| Table | Description |
|---|---|
| `Departments` | Stores department information |
| `Students` | Stores student details |
| `Courses` | Stores course information |
| `Instructors` | Stores instructor details |
| `Enrollments` | Stores student course enrollment records |

### 🗺️ Entity Relationship Diagram

```mermaid
erDiagram
    DEPARTMENTS ||--o{ STUDENTS : has
    DEPARTMENTS ||--o{ COURSES : offers
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : contains

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }

    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        int DepartmentID FK
    }

    COURSES {
        int CourseID PK
        varchar CourseName
        int Credits
        int DepartmentID FK
    }

    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        decimal Salary
    }

    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

> **Note:** Students and Courses have a Many-to-Many relationship through the Enrollments table. The Instructors table stores instructor information.

## 🔗 Database Relationships

- One Department can have multiple Students.
- One Department can offer multiple Courses.
- One Student can enroll in multiple Courses.
- One Course can have multiple Students.
- The Enrollments table connects Students and Courses.
- Primary Keys and Foreign Keys maintain data relationships.

## ⚙️ Project Workflow

```mermaid
flowchart TD
    A([🚀 Start]) --> B[Create UniversityDB]
    B --> C[Create Five Tables]
    C --> D[Define Primary and Foreign Keys]
    D --> E[Insert Sample Records]
    E --> F[Perform CRUD Operations]
    F --> G[Execute JOIN Queries]
    G --> H[Perform Subqueries]
    H --> I[Apply Aggregate and Date Functions]
    I --> J[Use CASE Statements]
    J --> K[Apply Window Functions]
    K --> L([📊 Analyse Results])

    classDef start fill:#bbf7d0,stroke:#15803d,stroke-width:2px,color:#111111
    classDef step fill:#bfdbfe,stroke:#1d4ed8,stroke-width:2px,color:#111111
    class A,L start
    class B,C,D,E,F,G,H,I,J,K step
```

## 🚀 Getting Started

### Prerequisites

- MySQL Server
- MySQL Command Line Client
- VS Code (Optional)

### Run the Project

1. Open MySQL Command Line Client.
2. Open the `main.sql` file in VS Code.
3. Copy the SQL script or execute it using your MySQL environment.
4. Run the complete script from top to bottom.
5. View the output of the SQL queries.

### Verify Database

```sql
USE UniversityDB;

SHOW TABLES;
```

**Expected Tables:**

```text
Departments
Students
Courses
Instructors
Enrollments
```

> **Note:** The script creates the database and tables. Running it again recreates the database and removes the existing data.

## 🔍 Query Showcase

### 1. 🔗 JOIN Operations

```mermaid
flowchart LR
    A["👨‍🎓 Students"] --> C["📝 Enrollments"]
    B["📚 Courses"] --> C
    C --> D["🔗 Combined Records"]

    classDef student fill:#bfdbfe,stroke:#1d4ed8,color:#111111
    classDef course fill:#bbf7d0,stroke:#15803d,color:#111111
    classDef enrollment fill:#fed7aa,stroke:#c2410c,color:#111111
    classDef result fill:#e9d5ff,stroke:#7e22ce,color:#111111
    class A student
    class B course
    class C enrollment
    class D result
```

The project uses INNER JOIN and LEFT JOIN to retrieve related student, enrollment, and course information.

### 2. 📊 Course Enrollment Analysis

Find courses with more than five enrolled students.

```sql
SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;
```

### 3. 🔍 Subquery Analysis

Find courses having more than ten students enrolled.

```sql
SELECT CourseName
FROM Courses
WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);
```

### 4. 📅 Date Function

Extract the enrollment year from the EnrollmentDate.

```sql
SELECT
    EnrollmentID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;
```

### 5. 📈 Window Function – Running Total

Calculate the cumulative number of students enrolled in each course.

```sql
SELECT
    CourseID,
    COUNT(StudentID) AS TotalStudents,
    SUM(COUNT(StudentID)) OVER (
        ORDER BY CourseID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Total
FROM Enrollments
GROUP BY CourseID;
```

### 6. ⚡ CASE Statement

Categorise students as Senior or Junior based on their enrollment date.

```sql
SELECT
    StudentID,
    EnrollmentDate,
    CASE
        WHEN YEAR(EnrollmentDate) <= 2022 THEN 'Senior'
        ELSE 'Junior'
    END AS StudentCategory
FROM Enrollments;
```

## 💡 SQL Concepts Practised

| SQL Concept | Purpose |
|---|---|
| `CREATE DATABASE` | Creating a database |
| `CREATE TABLE` | Creating relational tables |
| `INSERT` | Adding records |
| `SELECT` | Retrieving records |
| `UPDATE` | Modifying records |
| `DELETE` | Removing records |
| Primary Key | Uniquely identifying records |
| Foreign Key | Establishing relationships |
| `UNIQUE` | Preventing duplicate combinations |
| `INNER JOIN` | Retrieving matching records |
| `LEFT JOIN` | Retrieving all left-table records and matching records |
| `GROUP BY` | Grouping records |
| `HAVING` | Filtering grouped results |
| Aggregate Functions | `COUNT()`, `AVG()`, `MAX()` |
| Subqueries | Queries inside another query |
| `LIMIT` | Restricting result rows |
| Date Functions | Extracting year from dates |
| `CASE WHEN` | Conditional categorisation |
| Window Functions | Calculating running totals |

## 📁 Project Structure

```text
University_Management_System/
│
├── main.sql       # Main SQL script
├── Output.txt     # SQL execution output
└── README.md      # Project documentation
```

## 🎓 Learning Outcomes

- Learned to design and manage relational databases.
- Understood Primary Key and Foreign Key relationships.
- Practised CRUD operations.
- Gained experience with INNER JOIN and LEFT JOIN.
- Learned to write subqueries and aggregate queries.
- Practised date functions and conditional statements.
- Understood window functions and running totals.
- Improved practical MySQL problem-solving skills.

## 🔮 Future Improvements

- [ ] Add more student and course records.
- [ ] Create views for frequently used queries.
- [ ] Add stored procedures.
- [ ] Implement indexes for better query performance.
- [ ] Connect the database with a Python application.
- [ ] Develop a university management dashboard.

---

## 👩‍💻 Author

**Jenisha Ramani**

🎓 BCA Student | Aspiring Data Analyst

💻 SQL | Python | Data Analytics

---

**⭐ Thank you for visiting my University Management System project!**