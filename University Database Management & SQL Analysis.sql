

--Task - 1

CREATE DATABASE APEX_UNIVERSITY 
USE APEX_UNIVERSITY 

CREATE TABLE College (College_ID INT PRIMARY KEY, 
College_Name VARCHAR(50),
College_Area VARCHAR(50))

INSERT INTO College (College_ID, College_Name, College_Area)
VALUES
(1, 'ABC College', 'Jaipur'),
(2, 'XYZ College', 'Delhi'),
(3, 'Sunrise College', 'Mumbai'),
(4, 'Global College', 'Pune'),
(5, 'Modern College', 'Jaipur'),
(6, 'National College', 'Kota'),
(7, 'City College', 'Delhi'),
(8, 'Royal College', 'Udaipur'),
(9, 'Bright College', 'Agra'),
(10, 'Future College', 'Noida')




CREATE TABLE Department
(Dept_ID INT PRIMARY KEY,
College_ID INT, Dept_Name VARCHAR(50),
Dept_Facility VARCHAR(50),
FOREIGN KEY (College_ID) REFERENCES College(College_ID))

INSERT INTO Department (Dept_ID, College_ID, Dept_Name, Dept_Facility)
VALUES
(101, 1, 'Computer Science', 'Computer Lab'),
(102, 1, 'Commerce', 'Commerce Lab'),
(103, 2, 'Management', 'Seminar Hall'),
(104, 2, 'Science', 'Science Lab'),
(105, 3, 'Arts', 'Library'),
(106, 4, 'Computer Science', 'Computer Lab'),
(107, 5, 'Commerce', 'Accounts Lab'),
(108, 6, 'Mathematics', 'Math Lab'),
(109, 7, 'Physics', 'Physics Lab'),
(110, 8, 'Chemistry', 'Chemistry Lab')

CREATE TABLE Professor
(Professor_ID INT PRIMARY KEY,
Professor_Name VARCHAR(50),
Professor_Subject VARCHAR(50))

INSERT INTO Professor (Professor_ID, Professor_Name, Professor_Subject)
VALUES
(201, 'Rahul Sharma', 'SQL'),
(202, 'Priya Verma', 'Python'),
(203, 'Amit Singh', 'Mathematics'),
(204, 'Neha Gupta', 'Physics'),
(205, 'Rohit Mehta', 'Chemistry'),
(206, 'Pooja Jain', 'Accounting'),
(207, 'Vikas Kumar', 'Economics'),
(208, 'Anjali Sharma', 'Management'),
(209, 'Karan Malhotra', 'English'),
(210, 'Sneha Agarwal', 'Java')

ALTER TABLE Professor add dept_id int

UPDATE Professor
SET dept_id = 
    CASE Professor_ID
        WHEN 201 THEN 101
        WHEN 202 THEN 102
        WHEN 203 THEN 103
        WHEN 204 THEN 104
        WHEN 205 THEN 105
        WHEN 206 THEN 106
        WHEN 207 THEN 107
        WHEN 208 THEN 108
        WHEN 209 THEN 109
        WHEN 210 THEN 110
    END

Insert into Professor values 201 where dept_id 

CREATE TABLE Student
(Student_ID INT PRIMARY KEY,
Professor_ID INT,
Student_Name VARCHAR(50),
Student_Stream VARCHAR(50),
FOREIGN KEY (Professor_ID) REFERENCES Professor(Professor_ID))

INSERT INTO Student (Student_ID, Professor_ID, Student_Name, Student_Stream)
VALUES
(301, 201, 'Aarav', 'Computer Science'),
(302, 201, 'Riya', 'Computer Science'),
(303, 202, 'Kabir', 'Computer Science'),
(304, 203, 'Ishita', 'Mathematics'),
(305, 204, 'Arjun', 'Science'),
(306, 205, 'Meera', 'Science'),
(307, 206, 'Aditya', 'Commerce'),
(308, 207, 'Ananya', 'Commerce'),
(309, 208, 'Vivaan', 'Management'),
(310, 210, 'Diya', 'Computer Science')

SELECT * FROM COLLEGE
SELECT * FROM Department
SELECT * FROM Professor
SELECT * FROM Student

--Task - 2

--1. Give the information of College_ID and College_name from College_Table

SELECT College_id, college_name from College

-- 2. Show  Top 5 rows from Student table

SELECT TOP 5 * FROM Student

--3 What is the name of  professor  whose ID  is 5

SELECT PROFESSOR_ID, Professor_Name from Professor where Professor_id = 205

--4. Convert the name of the Professor into Upper case  

SELECT UPPER (Professor_Name) from Professor

UPDATE Professor SET Professor_Name = UPPER(Professor_Name)

--5. Show me the names of those students whose name is start with a

SELECT Student_id, Student_name from Student where Student_Name like 'A%'

--6. Give the name of those colleges whose end with E

SELECT College_id, College_name from College where College_Name like '%E'

--7.  Add one Salary Column in Professor_Table 

ALTER TABLE Professor ADD SALARY MONEY 

UPDATE Professor
SET Salary =
    CASE
        WHEN Professor_id BETWEEN 201 AND 204 THEN 100000
         WHEN Professor_id BETWEEN 205 AND 207 THEN 80000
          WHEN Professor_id BETWEEN 208 AND 210 THEN 60000
        
    END;

SELECT * FROM COLLEGE
SELECT * FROM Department
SELECT * FROM Professor
SELECT * FROM Student

--Add one Contact Column in Student_table

ALTER TABLE STUDENT ADD CONTECT_NO BIGINT

UPDATE Student
SET Contect_no = 
    CASE Student_ID
        WHEN 301 THEN 9876543210
        WHEN 302 THEN 9876543211
        WHEN 303 THEN 9876543212
        WHEN 304 THEN 9876543213
        WHEN 305 THEN 9876543214
        WHEN 306 THEN 9876543215
        WHEN 307 THEN 9876543216
        WHEN 308 THEN 9876543217
        WHEN 309 THEN 9876543218
        WHEN 310 THEN 9876543219
    END

--9. Find the total Salary of Professor 

SELECT SUM(SALARY) AS Total_Salary FROM PROFESSOR 

--10. Change datatype of any one column of any one Table

ALTER TABLE Professor
ALTER COLUMN SALARY INT

--Task 3

--1. Show first 5 records from Students table and Professor table Combine 

SELECT TOP 5 Professor_id,Professor_Name from Professor
UNION ALL
SELECT TOP 5 Professor_id, Student_Name FROM Student

--2. Apply Inner join on all 4 tables together(Syntax  is mandatory)

--Provide Collage name with Professor name , Student name with Student Stream

SELECT * FROM COLLEGE
SELECT * FROM Department
SELECT * FROM Professor
SELECT * FROM Student


SELECT 
    C.College_ID,
    C.College_Name,
    D.Dept_Name,
    P.Professor_Name,
    S.Student_Name,
    S.Student_Stream
FROM College C
INNER JOIN Department D
    ON C.College_ID = D.College_ID
INNER JOIN Professor P
    ON 1 = 1
INNER JOIN Student S
    ON P.Professor_ID = S.Professor_ID;

--3.sow Some null values from Department table and Professor table. 

SELECT 
    C.College_ID,
    C.College_Name,
    D.Dept_Name,
    P.Professor_Name
FROM College C
LEFT JOIN Department D
    ON C.College_ID = D.College_ID
LEFT JOIN Professor P
    ON 1 = 1
LEFT JOIN Student S
    ON P.Professor_ID = S.Professor_ID
    WHERE Dept_Name is NULL

--4. Create a View from College Table  and give those records whose college NAME START WITH C

CREATE VIEW C_VIEW AS SELECT College_id, College_Name from College where College_Name LIKE 'C%'

SELECT * FROM C_VIEW

--5. Create Stored Procedure  of Professor table
--WHTver customer ID will be given by user it should show whole records of it. 
 
CREATE PROCEDURE GET_RECORD_BY_PROFESSOR_ID
    @Professor_id INT
AS
BEGIN
    SELECT 
        Professor_ID,
        Professor_Name,
        Professor_Subject,
        SALARY
    FROM Professor
    WHERE Professor_ID = @Professor_id;
END

EXEC GET_RECORD_BY_PROFESSOR_ID 201

--6. Rename the College_Table to College_Tables_Data .

SP_RENAME 'College','College_Data'

SP_RENAME 'College_Data', 'College'

SP_RENAME 'College', 'College_table_data'
