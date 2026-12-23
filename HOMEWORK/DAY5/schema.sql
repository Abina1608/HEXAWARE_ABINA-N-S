-- Task 1 – SQL Server Database Design
-- Code transcribed from HOMEWORK5.docx

CREATE DATABASE TMS_DB;
GO

USE TMS_DB;
GO

-- CREATE LEARNER TABLE
CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK(Age >= 18),
    City VARCHAR(100) DEFAULT 'Bangalore'
);
GO

-- CREATE COURSE TABLE
CREATE TABLE Course
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    Duration_Days INT CHECK(Duration_Days > 0),
    Fee DECIMAL(10,2) CHECK(Fee >= 0)
);
GO

-- CREATE TRAINER TABLE
CREATE TABLE Trainer
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);
GO

-- CREATE BATCH TABLE
CREATE TABLE Batch
(
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL UNIQUE,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID)
        REFERENCES Trainer(Trainer_ID)
);
GO

-- CREATE ENROLLMENT TABLE
CREATE TABLE Enrollment
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE DEFAULT GETDATE(),
    FOREIGN KEY (Learner_ID)
        REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID),
    FOREIGN KEY (Batch_ID)
        REFERENCES Batch(Batch_ID)
);
GO

-- CREATE ATTENDANCE TABLE
CREATE TABLE Attendance
(
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(10)
        CHECK(Status IN ('Present', 'Absent')),
    FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment(Enrollment_ID)
);
GO

-- CREATE ASSESSMENT_SCORE TABLE
CREATE TABLE Assessment_Score
(
    Score_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5,2)
        CHECK(Score BETWEEN 0 AND 100),
    FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment(Enrollment_ID)
);
GO
