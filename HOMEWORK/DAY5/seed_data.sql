-- Task 1 – SQL Server sample data and operations
-- Code transcribed from HOMEWORK5.docx
USE TMS_DB;
GO

-- INSERT LEARNER RECORDS
INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(1, 'Swetha', 'swetha@gmail.com', 20, 'Chennai'),
(2, 'Priya', 'priya@gmail.com', 21, 'Madurai'),
(3, 'Abi', 'abi@gmail.com', 22, 'Coimbatore'),
(4, 'Kumari', 'kumari@gmail.com', 23, 'Salem'),
(5, 'Divya', 'divya@gmail.com', 19, 'Trichy');
GO

-- INSERT COURSE RECORDS
INSERT INTO Course
(Course_ID, Course_Name, Duration_Days, Fee)
VALUES
(1, 'Python Foundation', 23, 15000),
(2, 'Java Full Stack', 30, 20000),
(3, 'Data Analytics', 25, 18000);
GO

-- INSERT TRAINER RECORDS
INSERT INTO Trainer
(Trainer_ID, Trainer_Name, Email)
VALUES
(1, 'Bhavna Joshi', 'bhavna@gmail.com'),
(2, 'Amit Sharma', 'amit.trainer@gmail.com'),
(3, 'Neha Verma', 'neha.trainer@gmail.com');
GO

-- INSERT BATCH RECORDS
INSERT INTO Batch
(Batch_ID, Batch_Name, Course_ID, Trainer_ID)
VALUES
(101, 'Python Batch 2026', 1, 1),
(102, 'Java Batch 2026', 2, 2),
(103, 'Analytics Batch 2026', 3, 3);
GO

-- INSERT ENROLLMENT RECORDS
INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Course_ID, Batch_ID, Enrollment_Date)
VALUES
(1, 1, 1, 101, '2026-12-14'),
(2, 2, 1, 101, '2026-12-14'),
(3, 3, 2, 102, '2026-12-15'),
(4, 4, 2, 102, '2026-12-15'),
(5, 5, 3, 103, '2026-12-16');
GO

-- INSERT ATTENDANCE RECORDS
INSERT INTO Attendance
(Attendance_ID, Enrollment_ID, Attendance_Date, Status)
VALUES
(1, 1, '2026-12-18', 'Present'),
(2, 2, '2026-12-18', 'Present'),
(3, 3, '2026-12-18', 'Absent'),
(4, 4, '2026-12-18', 'Present'),
(5, 5, '2026-12-18', 'Absent');
GO

-- INSERT ASSESSMENT SCORES
INSERT INTO Assessment_Score
(Score_ID, Enrollment_ID, Assessment_Name, Score)
VALUES
(1, 1, 'SQL Assessment', 85),
(2, 2, 'SQL Assessment', 90),
(3, 3, 'Java Assessment', 78),
(4, 4, 'Java Assessment', 88),
(5, 5, 'Analytics Assessment', 92);
GO

-- DISPLAY ALL RECORDS
SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

-- RETRIEVE LEARNERS USING WHERE
SELECT * FROM Learner
WHERE Age = 19;

SELECT * FROM Learner
WHERE City = 'Chennai';

SELECT * FROM Learner
WHERE Age > 20;

-- UPDATE LEARNER RECORD
UPDATE Learner
SET Age = 25
WHERE Learner_ID = 3;

SELECT * FROM Learner
WHERE Learner_ID = 3;

-- INSERT AN INDEPENDENT LEARNER
INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(6, 'Ravi', 'ravi@gmail.com', 25, 'Pali');

-- DELETE LEARNER RECORD
DELETE FROM Learner
WHERE Learner_ID = 6;

SELECT * FROM Learner
WHERE Learner_ID = 6;

-- JOIN QUERY: LEARNER, COURSE, BATCH AND TRAINER DETAILS
SELECT
    L.Learner_Name,
    C.Course_Name,
    B.Batch_Name,
    T.Trainer_Name
FROM Enrollment E
INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

-- ATTENDANCE AND ASSESSMENT DETAILS
SELECT
    L.Learner_Name,
    A.Attendance_Date,
    A.Status,
    S.Assessment_Name,
    S.Score
FROM Enrollment E
INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
INNER JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
INNER JOIN Assessment_Score S
    ON E.Enrollment_ID = S.Enrollment_ID;

-- INVALID FOREIGN KEY INSERTION
-- Run this statement separately to observe the expected foreign-key error.
INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Course_ID, Batch_ID, Enrollment_Date)
VALUES
(6, 999, 1, 101, '2026-12-20');

-- VERIFY ALL TABLES
SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;
GO
