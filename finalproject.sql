
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    BirthDate DATE,
    EnrollmentDate DATE
);

-- Instructors Table
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

SQL Query Solutions
1. Perform CRUD Operations on all tables. 
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES (3, 'Charlie', 'Brown', 'charlie@email.com', '2001-03-10', '2023-01-15');
SELECT * FROM Courses;
UPDATE Instructors SET Email = 'alice.j@univ.com' WHERE InstructorID = 1;
DELETE FROM Enrollments WHERE EnrollmentID = 2;




2. Retrieve students who enrolled after 2022.
SQL
SELECT StudentID, FirstName, LastName, EnrollmentDate
FROM Students
WHERE EnrollmentDate > '2022-12-31';
3. Retrieve courses offered by the Mathematics department with a limit of 5 courses.
SQL
SELECT C.CourseID, C.CourseName
FROM Courses C
JOIN Departments D ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Mathematics'
LIMIT 5;
4. Get the number of students enrolled in each course, filtering for courses with more than 5 students.
SQL
SELECT
    C.CourseName,
    COUNT(E.StudentID) AS NumberOfStudents
FROM Courses C
JOIN Enrollments E ON C.CourseID = E.CourseID
GROUP BY C.CourseName
HAVING COUNT(E.StudentID) > 5;
5. Find students who are enrolled in both 'Introduction to SQL' and 'Data Structures'. (INTERSECT Logic)
SQL
SELECT S.StudentID, S.FirstName, S.LastName
FROM Students S
JOIN Enrollments E1 ON S.StudentID = E1.StudentID
JOIN Courses C1 ON E1.CourseID = C1.CourseID AND C1.CourseName = 'Introduction to SQL'
JOIN Enrollments E2 ON S.StudentID = E2.StudentID
JOIN Courses C2 ON E2.CourseID = C2.CourseID AND C2.CourseName = 'Data Structures'
GROUP BY S.StudentID, S.FirstName, S.LastName;
6. Find students who are either enrolled in 'Introduction to SQL' or 'Data Structures'. (UNION Logic)
SQL
SELECT DISTINCT S.StudentID, S.FirstName, S.LastName
FROM Students S
JOIN Enrollments E ON S.StudentID = E.StudentID
JOIN Courses C ON E.CourseID = C.CourseID
WHERE C.CourseName = 'Introduction to SQL' OR C.CourseName = 'Data Structures';
7. Calculate the average number of credits for all courses.
SQL
SELECT AVG(Credits) AS AverageCredits
FROM Courses;
8. Find the maximum salary of instructors in the Computer Science department.
SQL
SELECT MAX(I.Salary) AS MaxSalary_CS
FROM Instructors I
JOIN Departments D ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';
9. Count the number of students enrolled in each department.
SQL
SELECT
    D.DepartmentName,
    COUNT(DISTINCT E.StudentID) AS StudentsInDepartment
FROM Departments D
LEFT JOIN Courses C ON D.DepartmentID = C.DepartmentID
LEFT JOIN Enrollments E ON C.CourseID = E.CourseID
GROUP BY D.DepartmentName;
10. INNER JOIN: Retrieve students and their corresponding courses.
SQL
SELECT
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
INNER JOIN Enrollments E ON S.StudentID = E.StudentID
INNER JOIN Courses C ON E.CourseID = C.CourseID;
11. LEFT JOIN: Retrieve all students and their corresponding courses, if any.
SQL
SELECT
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
LEFT JOIN Enrollments E ON S.StudentID = E.StudentID
LEFT JOIN Courses C ON E.CourseID = C.CourseID;
12. Subquery: Find students enrolled in courses that have more than 10 students.
SQL
SELECT S.StudentID, S.FirstName, S.LastName
FROM Students S
WHERE S.StudentID IN (
    SELECT E.StudentID

    FROM Enrollments E
    WHERE E.CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);
13. Extract the year from the EnrollmentDate of students.
SQL
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;
14. Concatenate the instructor's first and last name.
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    Email
FROM Instructors;




15. Calculate the running total of students enrolled in courses.
SELECT
    E.EnrollmentID,
    E.StudentID,
    C.CourseName,
    E.EnrollmentDate,
    SUM(1) OVER (ORDER BY E.EnrollmentID) AS RunningTotalStudents
FROM Enrollments E
JOIN Courses C ON E.CourseID = C.CourseID
ORDER BY E.EnrollmentID;
16. Label students as 'Senior' or 'Junior' based on their year of enrollment.
SQL
SELECT
    StudentID,
    FirstName,
    EnrollmentDate,
    CASE
        WHEN DATEDIFF(CURRENT_DATE(), EnrollmentDate) > (4 * 365) THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus







