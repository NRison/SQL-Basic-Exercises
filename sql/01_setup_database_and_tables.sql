/*
PROJECT: SQL Basics Refresher
PURPOSE: Create a local synthetic healthcare-style practice database.
SAFETY: This script does NOT drop an existing database or delete existing rows.
        It creates missing tables and inserts the sample records only when
        their primary-key IDs are not already present.
PLATFORM: Microsoft SQL Server
*/

USE master;
GO
IF DB_ID(N'SQL_Basics_Refresher') IS NULL
BEGIN
    CREATE DATABASE SQL_Basics_Refresher;
END;
GO

USE SQL_Basics_Refresher;
GO

IF OBJECT_ID(N'dbo.Members', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Members (
        MemberID INT NOT NULL PRIMARY KEY,
        FirstName VARCHAR(40) NOT NULL,
        LastName VARCHAR(40) NOT NULL,
        DateOfBirth DATE NOT NULL,
        StateCode CHAR(2) NOT NULL
    );
END;
GO

IF OBJECT_ID(N'dbo.Enrollments', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Enrollments (
        EnrollmentID INT NOT NULL PRIMARY KEY,
        MemberID INT NOT NULL,
        PlanName VARCHAR(60) NOT NULL,
        EffectiveDate DATE NOT NULL,
        EndDate DATE NULL,
        EnrollmentStatus VARCHAR(20) NOT NULL,
        CONSTRAINT FK_Enrollments_Members
            FOREIGN KEY (MemberID) REFERENCES dbo.Members(MemberID)
    );
END;
GO

IF OBJECT_ID(N'dbo.Providers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Providers (
        ProviderID INT NOT NULL PRIMARY KEY,
        ProviderName VARCHAR(100) NOT NULL,
        ProviderType VARCHAR(40) NOT NULL,
        StateCode CHAR(2) NOT NULL
    );
END;
GO

IF OBJECT_ID(N'dbo.Claims', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Claims (
        ClaimID INT NOT NULL PRIMARY KEY,
        MemberID INT NOT NULL,
        ProviderID INT NOT NULL,
        ServiceDate DATE NOT NULL,
        ClaimAmount DECIMAL(10,2) NOT NULL,
        ClaimStatus VARCHAR(20) NOT NULL,
        CONSTRAINT FK_Claims_Members
            FOREIGN KEY (MemberID) REFERENCES dbo.Members(MemberID),
        CONSTRAINT FK_Claims_Providers
            FOREIGN KEY (ProviderID) REFERENCES dbo.Providers(ProviderID)
    );
END;
GO

-- Seed fictional members only when each MemberID is absent.
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1001)
    INSERT INTO dbo.Members (MemberID, FirstName, LastName, DateOfBirth, StateCode)
    VALUES (1001, 'Jordan', 'Lee', '1988-03-14', 'NY');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1002)
    INSERT INTO dbo.Members VALUES (1002, 'Casey', 'Patel', '1994-07-22', 'NJ');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1003)
    INSERT INTO dbo.Members VALUES (1003, 'Riley', 'Brooks', '1979-11-05', 'NY');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1004)
    INSERT INTO dbo.Members VALUES (1004, 'Morgan', 'Diaz', '2001-01-19', 'CT');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1005)
    INSERT INTO dbo.Members VALUES (1005, 'Avery', 'Chen', '1985-09-30', 'PA');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1006)
    INSERT INTO dbo.Members VALUES (1006, 'Quinn', 'Reed', '1998-05-11', 'NY');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1007)
    INSERT INTO dbo.Members VALUES (1007, 'Drew', 'Carter', '1972-12-02', 'NJ');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1008)
    INSERT INTO dbo.Members VALUES (1008, 'Skyler', 'Price', '1991-06-08', 'CT');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1009)
    INSERT INTO dbo.Members VALUES (1009, 'Alex', 'Rivera', '1982-02-25', 'PA');
IF NOT EXISTS (SELECT 1 FROM dbo.Members WHERE MemberID = 1010)
    INSERT INTO dbo.Members VALUES (1010, 'Taylor', 'Morgan', '1996-10-16', 'NY');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5001)
    INSERT INTO dbo.Enrollments VALUES (5001,1001,'PPO Silver','2025-01-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5002)
    INSERT INTO dbo.Enrollments VALUES (5002,1002,'HMO Basic','2025-02-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5003)
    INSERT INTO dbo.Enrollments VALUES (5003,1003,'PPO Gold','2024-01-01','2025-12-31','Terminated');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5004)
    INSERT INTO dbo.Enrollments VALUES (5004,1004,'HMO Basic','2025-03-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5005)
    INSERT INTO dbo.Enrollments VALUES (5005,1005,'PPO Silver','2025-01-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5006)
    INSERT INTO dbo.Enrollments VALUES (5006,1006,'HMO Plus','2025-04-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5007)
    INSERT INTO dbo.Enrollments VALUES (5007,1007,'PPO Gold','2024-01-01','2024-12-31','Terminated');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5008)
    INSERT INTO dbo.Enrollments VALUES (5008,1008,'HMO Basic','2025-05-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5009)
    INSERT INTO dbo.Enrollments VALUES (5009,1009,'PPO Silver','2025-01-01',NULL,'Active');
IF NOT EXISTS (SELECT 1 FROM dbo.Enrollments WHERE EnrollmentID = 5010)
    INSERT INTO dbo.Enrollments VALUES (5010,1010,'HMO Plus','2025-06-01',NULL,'Active');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Providers WHERE ProviderID = 2001)
    INSERT INTO dbo.Providers VALUES (2001,'Northside Family Practice','Primary Care','NY');
IF NOT EXISTS (SELECT 1 FROM dbo.Providers WHERE ProviderID = 2002)
    INSERT INTO dbo.Providers VALUES (2002,'Harbor Imaging Center','Imaging','NJ');
IF NOT EXISTS (SELECT 1 FROM dbo.Providers WHERE ProviderID = 2003)
    INSERT INTO dbo.Providers VALUES (2003,'Metro Cardiology Group','Specialist','NY');
IF NOT EXISTS (SELECT 1 FROM dbo.Providers WHERE ProviderID = 2004)
    INSERT INTO dbo.Providers VALUES (2004,'Pine Street Pediatrics','Primary Care','CT');
IF NOT EXISTS (SELECT 1 FROM dbo.Providers WHERE ProviderID = 2005)
    INSERT INTO dbo.Providers VALUES (2005,'Keystone Laboratory','Laboratory','PA');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9001)
    INSERT INTO dbo.Claims VALUES (9001,1001,2001,'2025-10-03',145.00,'Paid');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9002)
    INSERT INTO dbo.Claims VALUES (9002,1001,2003,'2025-10-18',325.50,'Pending');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9003)
    INSERT INTO dbo.Claims VALUES (9003,1002,2002,'2025-09-12',210.00,'Paid');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9004)
    INSERT INTO dbo.Claims VALUES (9004,1003,2001,'2025-08-21',125.00,'Denied');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9005)
    INSERT INTO dbo.Claims VALUES (9005,1004,2004,'2025-11-02',180.00,'Paid');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9006)
    INSERT INTO dbo.Claims VALUES (9006,1005,2005,'2025-11-09',85.75,'Pending');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9007)
    INSERT INTO dbo.Claims VALUES (9007,1006,2003,'2025-11-15',410.00,'Paid');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9008)
    INSERT INTO dbo.Claims VALUES (9008,1001,2001,'2025-12-01',160.00,'Paid');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9009)
    INSERT INTO dbo.Claims VALUES (9009,1008,2004,'2025-12-04',195.00,'Pending');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9010)
    INSERT INTO dbo.Claims VALUES (9010,1009,2005,'2025-12-07',95.00,'Denied');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9011)
    INSERT INTO dbo.Claims VALUES (9011,1010,2002,'2025-12-10',230.00,'Paid');
IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 9012)
    INSERT INTO dbo.Claims VALUES (9012,1006,2001,'2025-12-12',155.00,'Pending');
GO

SELECT 'Database and sample tables are ready.' AS SetupStatus;
SELECT (SELECT COUNT(*) FROM dbo.Members) AS MemberRows,
       (SELECT COUNT(*) FROM dbo.Enrollments) AS EnrollmentRows,
       (SELECT COUNT(*) FROM dbo.Providers) AS ProviderRows,
       (SELECT COUNT(*) FROM dbo.Claims) AS ClaimRows;
GO
