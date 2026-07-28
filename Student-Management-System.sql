CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE Students(
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_name VARCHAR(100),
gender VARCHAR(10),
dob DATE,
phone VARCHAR(15),
email VARCHAR(100),
city VARCHAR(50)
);

CREATE TABLE Courses(
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_name VARCHAR(100),
duration VARCHAR(30),
fees DECIMAL(10,2)
);

CREATE TABLE Faculty(
faculty_id INT PRIMARY KEY AUTO_INCREMENT,
faculty_name VARCHAR(100),
department VARCHAR(50)
);

CREATE TABLE Enrollments(
enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
course_id INT,
faculty_id INT,
enroll_date DATE,
FOREIGN KEY(student_id) REFERENCES Students(student_id),
FOREIGN KEY(course_id) REFERENCES Courses(course_id),
FOREIGN KEY(faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Attendance(
attendance_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
attendance_percentage DECIMAL(5,2),
FOREIGN KEY(student_id) REFERENCES Students(student_id)
);

CREATE TABLE Marks(
mark_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
subject VARCHAR(50),
marks INT,
FOREIGN KEY(student_id) REFERENCES Students(student_id)
);

CREATE TABLE Fees(
payment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
amount DECIMAL(10,2),
payment_date DATE,
status VARCHAR(20),
FOREIGN KEY(student_id) REFERENCES Students(student_id)
);

INSERT INTO Students(student_name,gender,dob,phone,email,city) VALUES
('Teja','Male','2004-04-10','9876543210','teja@gmail.com','Hyderabad'),
('Rahul','Male','2003-08-20','9876543211','rahul@gmail.com','Vijayawada'),
('Priya','Female','2004-01-15','9876543212','priya@gmail.com','Guntur'),
('Anjali','Female','2003-09-09','9876543213','anjali@gmail.com','Vizag'),
('Kiran','Male','2004-06-05','9876543214','kiran@gmail.com','Warangal');

INSERT INTO Courses(course_name,duration,fees) VALUES
('Java Full Stack','6 Months',45000),
('Python','4 Months',30000),
('Data Science','8 Months',60000),
('AI & ML','9 Months',70000);

INSERT INTO Faculty(faculty_name,department) VALUES
('Ramesh','Java'),
('Suresh','Python'),
('Anitha','AI'),
('Kavitha','Data Science');

INSERT INTO Enrollments(student_id,course_id,faculty_id,enroll_date) VALUES
(1,1,1,'2026-01-15'),
(2,2,2,'2026-01-20'),
(3,3,4,'2026-02-01'),
(4,4,3,'2026-02-10'),
(5,1,1,'2026-02-15');

INSERT INTO Attendance(student_id,attendance_percentage) VALUES
(1,92),
(2,85),
(3,78),
(4,95),
(5,88);

INSERT INTO Marks(student_id,subject,marks) VALUES
(1,'Java',90),
(2,'Python',85),
(3,'SQL',80),
(4,'Machine Learning',95),
(5,'Java',88);

INSERT INTO Fees(student_id,amount,payment_date,status) VALUES
(1,45000,'2026-01-15','Paid'),
(2,30000,'2026-01-20','Paid'),
(3,60000,'2026-02-01','Pending'),
(4,70000,'2026-02-10','Paid'),
(5,45000,'2026-02-15','Pending');

SELECT * FROM Students;

SELECT student_name,city FROM Students;

SELECT * FROM Students WHERE city='Hyderabad';

SELECT * FROM Courses;

SELECT * FROM Fees WHERE status='Pending';

SELECT student_name,email FROM Students ORDER BY student_name;

SELECT COUNT(*) FROM Students;

SELECT AVG(marks) FROM Marks;

SELECT MAX(marks) FROM Marks;

SELECT MIN(marks) FROM Marks;

SELECT SUM(amount) FROM Fees;

SELECT student_name,course_name
FROM Students
JOIN Enrollments
ON Students.student_id=Enrollments.student_id
JOIN Courses
ON Courses.course_id=Enrollments.course_id;

SELECT student_name,faculty_name
FROM Students
JOIN Enrollments
ON Students.student_id=Enrollments.student_id
JOIN Faculty
ON Faculty.faculty_id=Enrollments.faculty_id;

SELECT student_name,attendance_percentage
FROM Students
JOIN Attendance
ON Students.student_id=Attendance.student_id;

SELECT student_name,marks
FROM Students
JOIN Marks
ON Students.student_id=Marks.student_id;

SELECT city,COUNT(*) FROM Students
GROUP BY city;

SELECT status,COUNT(*) FROM Fees
GROUP BY status;

SELECT student_name
FROM Students
WHERE student_id IN
(SELECT student_id FROM Fees WHERE status='Pending');

SELECT student_name
FROM Students
WHERE student_id NOT IN
(SELECT student_id FROM Fees WHERE status='Pending');

SELECT student_name,marks
FROM Students
JOIN Marks
ON Students.student_id=Marks.student_id
ORDER BY marks DESC;

CREATE VIEW Student_Report AS
SELECT
Students.student_name,
Courses.course_name,
Attendance.attendance_percentage,
Marks.marks,
Fees.status
FROM Students
JOIN Enrollments
ON Students.student_id=Enrollments.student_id
JOIN Courses
ON Courses.course_id=Enrollments.course_id
JOIN Attendance
ON Attendance.student_id=Students.student_id
JOIN Marks
ON Marks.student_id=Students.student_id
JOIN Fees
ON Fees.student_id=Students.student_id;


DELIMITER $$

CREATE PROCEDURE GetStudentMarks()
BEGIN
SELECT student_name,marks
FROM Students
JOIN Marks
ON Students.student_id=Marks.student_id;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER CheckMarks
BEFORE INSERT
ON Marks
FOR EACH ROW
BEGIN
IF NEW.marks>100 THEN
SET NEW.marks=100;
END IF;
END$$

DELIMITER ;


SELECT * FROM Student_Report;
CALL GetStudentMarks();