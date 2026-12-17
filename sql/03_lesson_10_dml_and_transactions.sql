/*
LESSON 10 — INSERT, UPDATE, DELETE, BEGIN TRANSACTION, ROLLBACK
IMPORTANT: Run this complete file as one exercise. It uses a transaction
           and rolls the test record back, leaving the seed data unchanged.
*/
USE SQL_Basics_Refresher;
GO

/* A. INSERT: add a temporary member record. */
BEGIN TRANSACTION;

INSERT INTO dbo.Members
    (MemberID, FirstName, LastName, DateOfBirth, StateCode)
VALUES
    (1099, 'Demo', 'Record', '1990-01-01', 'NY');

SELECT *
FROM dbo.Members
WHERE MemberID = 1099;

/* B. UPDATE: modify the temporary record. */
UPDATE dbo.Members
SET StateCode = 'NJ'
WHERE MemberID = 1099;

SELECT *
FROM dbo.Members
WHERE MemberID = 1099;

/* C. DELETE: remove the temporary record inside the transaction. */
DELETE FROM dbo.Members
WHERE MemberID = 1099;

SELECT *
FROM dbo.Members
WHERE MemberID = 1099;

/* D. ROLLBACK: undo all uncommitted work in this transaction. */
ROLLBACK TRANSACTION;

/* Final verification: the temporary record should not exist. */
SELECT *
FROM dbo.Members
WHERE MemberID = 1099;
GO

/* Separate demonstration of the same transaction concept using INSERT + UPDATE. */
BEGIN TRANSACTION;

INSERT INTO dbo.Members
    (MemberID, FirstName, LastName, DateOfBirth, StateCode)
VALUES
    (1098, 'Sample', 'Transaction', '1993-08-12', 'CT');

UPDATE dbo.Members
SET StateCode = 'NY'
WHERE MemberID = 1098;

-- This SELECT should show StateCode = NY before rollback.
SELECT *
FROM dbo.Members
WHERE MemberID = 1098;

ROLLBACK TRANSACTION;

-- This SELECT should return zero rows after rollback.
SELECT *
FROM dbo.Members
WHERE MemberID = 1098;
GO
