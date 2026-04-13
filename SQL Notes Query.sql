# QUESTION 

CREATE DATABASE college;

CREATE DATABASE IF NOT EXISTS college;

DROP DATABASE IF EXISTS company;

USE college;

CREATE TABLE student(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT NOT NULL
);

INSERT INTO student VALUES(1 , "Aman" , 26);
INSERT INTO student VALUES(2 , "Shradha" , 24);

SELECT * FROM student;

SHOW DATABASES;

SHOW TABLES;

# QUESTION 

CREATE TABLE student2(
    rollno INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO student2
(rollno , name)
VALUES
(101 , "Karan"),
(102 , "Arjun"),
(103 , "Ram");

INSERT INTO student2 VALUES(104 , "Shyam");

SELECT * FROM student2;

# QUESTION 

CREATE DATABASE xyz_company;

USE xyz_company;

CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT
);

INSERT INTO employee
(id , name , salary)
VALUES
(1 , "Adam" , 25000),
(2 , "Bob" , 30000),
(3 , "Casey" , 40000);

SELECT * FROM employee;

CREATE DATABASE IF NOT EXISTS sample;

USE sample;

# UNIQUE --> all values in column are different 

CREATE TABLE temp1(
    id INT UNIQUE
);

INSERT INTO temp1 VALUES(101);
INSERT INTO temp1 VALUES(102);

SELECT * FROM temp1;

# DEFAULT --> sets the default value of a column

CREATE TABLE emp(
    id INT,
    salary INT DEFAULT 25000);
    
INSERT INTO emp (id) VALUES(101);    

SELECT * FROM emp;

CREATE TABLE student3(
   rollno INT PRIMARY KEY,
   name VARCHAR(50),
   marks INT NOT NULL,
   grade VARCHAR(1),
   city VARCHAR(20)
);

INSERT INTO student3
(rollno , name , marks , grade , city)
VALUES
(101 , "Anil" , 78 , "C" , "Pune"),
(102 , "Bhumika" , 93 , "A" , "Mumbai"),
(103, "Chetan" , 85 , "B" , "Mumbai"),
(104 , "Dhruv" , 96 , "A" , "Delhi"),
(105 , "Emanuel" , 92 , "F" , "Delhi"),
(106 , "Farah" , 82 , "B" , "Delhi");

# SELECT --> used to select any data from the database

SELECT * FROM student3;

SELECT name , marks FROM student3;

SELECT city FROM student3;

SELECT DISTINCT city FROM student3;

# WHERE CLAUSE --> To define some conditions 

SELECT * FROM student3
WHERE marks > 80;

SELECT * FROM student3
WHERE city = "Mumbai";

# Using arithmetic operators in WHERE 

SELECT * FROM student3
WHERE marks + 10 > 100;

SELECT * FROM student3
WHERE marks = 93;

# Using logical operators in WHERE 

SELECT * FROM student3
WHERE marks > 80 AND city = "Mumbai";

SELECT * FROM student3
WHERE marks > 90 OR city = "Mumbai";

SELECT * FROM student3
WHERE marks BETWEEN 80 AND 90;

SELECT * FROM student3
WHERE city IN ("Delhi" , "Mumbai" , "Gurgaon");

SELECT * FROM student3
WHERE city IN ("Faridabad" , "Gurgaon");

SELECT * FROM student3
WHERE city NOT IN ("Delhi" , "Mumbai");

# LIMIT clause

SELECT * FROM student3
LIMIT 3;

SELECT * FROM student3
WHERE marks > 75;

SELECT * FROM student3
WHERE marks > 75
LIMIT 3;

# ORDER BY clause --> To sort in ASC or desc

SELECT * FROM student3
ORDER BY city ASC;

SELECT * FROM student3
ORDER BY marks ASC;

SELECT * FROM student3
ORDER BY marks DESC;

SELECT * FROM student3
ORDER BY marks DESC
LIMIT 3;

# Aggregate Functions 

SELECT marks FROM student3;

SELECT MAX(marks) FROM student3;

SELECT MIN(marks) FROM student3;

SELECT AVG(marks) FROM student3;

SELECT COUNT(rollno) FROM student3;

# GROUP BY Clause

SELECT city FROM student3
GROUP BY city;

# Generally we use GROUP BY with some Aggregate Function 

SELECT city , COUNT(rollno) FROM student3
GROUP BY city;

SELECT city , name , COUNT(rollno) FROM student3
GROUP BY city , name;

SELECT city , AVG(marks) FROM student3
GROUP BY city;

SELECT city , AVG(marks) FROM student3
GROUP BY city
ORDER BY city;

SELECT city , AVG(marks) FROM student3
GROUP BY city
ORDER BY AVG(marks);

SELECT city , AVG(marks) FROM student3
GROUP BY city
ORDER BY AVG(marks) DESC;

SELECT grade FROM student3
GROUP BY grade;

SELECT grade FROM student3
GROUP BY grade
ORDER BY grade;

SELECT grade , COUNT(rollno) FROM student3
GROUP BY grade
ORDER BY grade;

# Having Clause

SELECT city , COUNT(rollno) FROM student3
GROUP BY city
HAVING MAX(marks) > 90;

# General Order

SELECT city FROM student3
WHERE grade = "A"
GROUP BY city;

SELECT city FROM student3
WHERE grade = "A"
GROUP BY city
HAVING MAX(marks) > 93;

SELECT city FROM student3
WHERE grade = "A"
GROUP BY city
HAVING MAX(marks) > 93
ORDER BY city DESC;

# Table related queries  1. UPDATE

# For Safe mode on
# SET SQL_SAFE_UPDATES = 1;

# For Safe mode off
# SET SQL_SAFE_UPDATES = 0;

SET SQL_SAFE_UPDATES = 0;

UPDATE student3
SET grade = "o"
WHERE grade = "A";

SELECT * FROM student3;

UPDATE student3
SET marks = 82
WHERE rollno = 105;

UPDATE student3
SET grade = "B"
WHERE marks BETWEEN 80 AND 90;

UPDATE student3
SET marks = marks + 1;

UPDATE student3
SET marks = 12
WHERE rollno = 105;

# Table related queries  1. DELETE 

DELETE FROM student3
WHERE marks < 33;

# Poora data delete ho jayega , Be careful
DELETE FROM student3;

# QUESTION 

CREATE DATABASE paypal;

USE paypal;

CREATE TABLE amount(
    customer_id INT PRIMARY KEY,
    customer VARCHAR(20),
    mode VARCHAR(20),
    city VARCHAR(20)
);

INSERT INTO amount
(customer_id , customer , mode , city)
VALUES
(101 , "Olivia Barrett" , "Netbanking" , "Portland"),
(102 , "Ethan Sinclair" , "Credit Card" , "Miami"),
(103 , "Maya Hernandez" , "Credit Card" , "Seattle"),
(104 , "Liam Donovan" , "Netbanking" , "Denver"),
(105 , "Sophia Nguyen" , "Credit Card" , "New Orleans"),
(106 , "Caleb Foster" , "Debit Card" , "Minneapolis"),
(107 , "Ava Patel" , "Debit Card" , "Phoenix"),
(108 , "Lucas Carter" , "Netbanking" , "Bostan"),
(109 , "Isabella Martinez" , "Netbanking" , "Nashville"),
(110 , "Jackson Brooks" , "Credit Card" , "Bostan");

SELECT mode , COUNT(customer) FROM amount
GROUP BY mode
ORDER BY mode DESC;

# Revisiting FK

CREATE TABLE dept(
   id INT PRIMARY KEY,
   name VARCHAR(50)
);

CREATE TABLE teacher(
	id INT PRIMARY KEY,
   name VARCHAR(50),
   dept_id INT,
   FOREIGN KEY (dept_id) REFERENCES dept(id)
);

# Cascading for FK 

CREATE TABLE dept(
   id INT PRIMARY KEY,
   name VARCHAR(50)
);

INSERT INTO dept 
VALUES
(101 , "English"),
(102 , "IT");

SELECT * FROM dept;

UPDATE dept
SET id = 103
WHERE id = 102;

UPDATE dept
SET id = 111
WHERE id = 101;

CREATE TABLE teacher(
	id INT PRIMARY KEY,
   name VARCHAR(50),
   dept_id INT,
   FOREIGN KEY (dept_id) REFERENCES dept(id)
   ON UPDATE CASCADE
   ON DELETE CASCADE
);

INSERT INTO teacher
VALUES
(101 , "Adam" , 101),
(102 , "Eve" , 102);

SELECT * FROM teacher;

# Table related queries  3. ALTER

# ALTER --> ADD column , DROP column , RENAME table name 
#       --> CHANGE column(rename) , MODIFY column(modify datatype/constraint) 

ALTER TABLE student3
ADD COLUMN age INT;

SELECT * FROM student3;

ALTER TABLE student3
DROP COLUMN age;

ALTER TABLE student3
ADD COLUMN age INT NOT NULL DEFAULT 19;

ALTER TABLE student3
MODIFY COLUMN age VARCHAR(2);

INSERT INTO student3
(rollno , name , marks , age)
VALUES
(107 , "Gargi" , 68 , 100);   # error

ALTER TABLE student3 
CHANGE age stu_age INT;

INSERT INTO student3
(rollno , name , marks , stu_age)
VALUES
(107 , "Gargi" , 68 , 100);

ALTER TABLE student3 
DROP COLUMN stu_age;

ALTER TABLE student3 
RENAME TO stu;

ALTER TABLE stu
RENAME TO student3;

# Table related queries  4. Truncate

# TRUNCATE --> to delete table's data
# DROP     --> it deletes the table 

TRUNCATE TABLE student3;

# QUESTION 

ALTER TABLE student3
CHANGE name full_name VARCHAR(50);

SELECT * FROM student3;

DELETE FROM student3
WHERE marks < 80;

ALTER TABLE student3
DROP COLUMN grade;

# JOINS --> INNER , OUTER 

# OUTER JOIN --> LEFT , RIGHT , FULL 

CREATE TABLE student5(
   id INT PRIMARY KEY,
   name VARCHAR(50)
);

INSERT INTO student5
(id , name)
VALUES
(101 , "Adam"),
(102 , "Bob"),
(103 , "Casey");

CREATE TABLE courses(
    id INT PRIMARY KEY,
    course VARCHAR(50)
);

INSERT INTO courses
(id , course)
VALUES
(102 , "English"),
(105 , "Math"),
(103 , "Science"),
(107 , "Computer Science");

SELECT * FROM student5;

SELECT * FROM courses;

SELECT * FROM student5
INNER JOIN courses
ON student5.id = courses.id;

# alias --> alternate name 

SELECT * FROM student5 as s
INNER JOIN courses as c 
ON s.id = c.id;

SELECT * FROM student5 as s
LEFT JOIN courses as c 
ON s.id = c.id;

SELECT * FROM student5 as s
RIGHT JOIN courses as c 
ON s.id = c.id;

SELECT * FROM student5 as s
LEFT JOIN courses as c 
ON s.id = c.id
UNION
SELECT * FROM student5 as s
RIGHT JOIN courses as c 
ON s.id = c.id;

# Left exclusive join 

SELECT * FROM student5 as s
LEFT JOIN courses as c 
ON s.id = c.id;

SELECT * FROM student5 as s
LEFT JOIN courses as c 
ON s.id = c.id
WHERE c.id IS NULL;

# Right exclusive join 

SELECT * FROM student5 as s
RIGHT JOIN courses as c 
ON s.id = c.id;

SELECT * FROM student5 as s
RIGHT JOIN courses as c 
ON s.id = c.id
WHERE s.id IS NULL;

# Full exclusive join (Khud karna hai)

# Self join 

CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO employee
(id , name , manager_id)
VALUES
(101 , "Adam" , 103),
(102 , "Bob" , 104),
(103 , "Casey" , NULL),
(104 , "Donald" , 103);

SELECT * FROM employee;

SELECT * FROM employee as a
JOIN employee as b
ON a.id = b.manager_id;

SELECT a.name , b.name FROM employee as a
JOIN employee as b
ON a.id = b.manager_id;

SELECT a.name as manager_name , b.name FROM employee as a
JOIN employee as b
ON a.id = b.manager_id;

# UNION 

SELECT name FROM employee
UNION 
SELECT name FROM employee;

# UNION ALL

SELECT name FROM employee
UNION ALL
SELECT name FROM employee;

# SQL sub queries --> select from where
# Subquery
# Inner query
# Nested query

SELECT * FROM student3;

SELECT AVG(marks) 
FROM student3;

SELECT AVG(marks) FROM student3;

SELECT name FROM student3
WHERE marks > 89.0000;

SELECT name , marks FROM student3
WHERE marks > 89.0000;

SELECT name , marks FROM student3
WHERE marks > (SELECT AVG(marks) FROM student3);

# SQL sub queries with WHERE
# QUESTION 

SELECT rollno FROM student3
WHERE rollno % 2 = 0;

SELECT name FROM student3
WHERE rollno IN (102 , 104 , 106);

SELECT name , rollno FROM student3
WHERE rollno IN (102 , 104 , 106);

SELECT name , rollno FROM student3
WHERE rollno IN (
    SELECT rollno FROM student3
    WHERE rollno % 2 = 0
);

# SQL sub queries with FROM 
# QUESTION 

SELECT * FROM student3
WHERE city = "Delhi";

SELECT MAX(marks) FROM student3;

SELECT MAX(marks) FROM (
   SELECT * FROM student3
   WHERE city = "Delhi"
) as temp;

SELECT MAX(marks) FROM (
   SELECT * FROM student3
   WHERE city = "Mumbai"
) as temp;

# OR

SELECT MAX(marks) FROM student3
WHERE city = "Mumbai";

SELECT (SELECT MAX(marks) FROM student3), name 
FROM student3;

# SQL sub queries with SELECT
# QUESTION (Khud karna hai)

# MySQL Views

CREATE VIEW view1 AS
SELECT rollno , name , marks FROM student3;

SELECT * FROM view1;

SELECT * FROM view1
WHERE marks > 90;

DROP VIEW view1;