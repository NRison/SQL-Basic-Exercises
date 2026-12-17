/* Suggested answers for sql/04_practice_exercises.sql */
USE SQL_Basics_Refresher;
GO

-- 1.
SELECT MemberID, FirstName, LastName
FROM dbo.Members;
GO

-- 2.
SELECT *
FROM dbo.Members
WHERE StateCode = 'NY';
GO

-- 3.
SELECT *
FROM dbo.Claims
ORDER BY ServiceDate DESC;
GO

-- 4.
SELECT DISTINCT ClaimStatus
FROM dbo.Claims
ORDER BY ClaimStatus;
GO

-- 5.
SELECT TOP (5) ClaimID, MemberID, ClaimAmount, ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC;
GO

-- 6.
SELECT COUNT(*) AS TotalClaims,
       SUM(ClaimAmount) AS TotalClaimAmount
FROM dbo.Claims;
GO

-- 7.
SELECT ClaimStatus, COUNT(*) AS TotalClaims
FROM dbo.Claims
GROUP BY ClaimStatus;
GO

-- 8.
SELECT ClaimStatus, COUNT(*) AS TotalClaims
FROM dbo.Claims
GROUP BY ClaimStatus
HAVING COUNT(*) > 3;
GO

-- 9.
SELECT m.FirstName, m.LastName, c.ClaimID, c.ClaimAmount
FROM dbo.Members AS m
INNER JOIN dbo.Claims AS c
    ON m.MemberID = c.MemberID;
GO

-- 10.
SELECT m.FirstName, m.LastName, c.ClaimID, c.ClaimStatus,
       p.ProviderName, p.ProviderType
FROM dbo.Members AS m
INNER JOIN dbo.Claims AS c
    ON m.MemberID = c.MemberID
INNER JOIN dbo.Providers AS p
    ON c.ProviderID = p.ProviderID;
GO

-- 11. Use a new ID and execute the complete transaction block together.
BEGIN TRANSACTION;
INSERT INTO dbo.Members
    (MemberID, FirstName, LastName, DateOfBirth, StateCode)
VALUES
    (1097, 'Practice', 'Member', '1991-05-10', 'CT');
UPDATE dbo.Members
SET StateCode = 'NY'
WHERE MemberID = 1097;
SELECT * FROM dbo.Members WHERE MemberID = 1097;
ROLLBACK TRANSACTION;
SELECT * FROM dbo.Members WHERE MemberID = 1097;
GO
