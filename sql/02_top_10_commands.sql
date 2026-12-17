/*
PROJECT: SQL Basics Refresher
RUN: Execute sql/01_setup_database_and_tables.sql first.
TIP: Run one lesson section at a time and inspect the Results grid.
*/
USE SQL_Basics_Refresher;
GO

/* LESSON 1 — SELECT: choose columns */
SELECT FirstName, LastName
FROM dbo.Members;
GO

SELECT MemberID, FirstName, LastName, DateOfBirth, StateCode
FROM dbo.Members;
GO

/* LESSON 2 — WHERE: filter rows */
SELECT MemberID, FirstName, LastName, StateCode
FROM dbo.Members
WHERE StateCode = 'NY';
GO

SELECT *
FROM dbo.Members
WHERE StateCode = 'NY'
  AND FirstName = 'Jordan';
GO

SELECT *
FROM dbo.Members
WHERE StateCode = 'NY'
   OR StateCode = 'NJ';
GO

-- Parentheses make the intended AND/OR logic explicit.
SELECT *
FROM dbo.Members
WHERE StateCode = 'NY'
  AND (FirstName = 'Jordan' OR FirstName = 'Quinn');
GO

/* LESSON 3 — ORDER BY: sort rows */
SELECT ClaimID, MemberID, ServiceDate, ClaimAmount, ClaimStatus
FROM dbo.Claims
ORDER BY ServiceDate ASC;
GO

SELECT ClaimID, MemberID, ServiceDate, ClaimAmount, ClaimStatus
FROM dbo.Claims
ORDER BY ServiceDate DESC;
GO

-- Sort by claim amount from highest to lowest.
SELECT ClaimID, MemberID, ClaimAmount, ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC;
GO

-- Multiple sort keys: amount first, then service date.
SELECT ClaimID, MemberID, ServiceDate, ClaimAmount, ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC, ServiceDate DESC;
GO

/* LESSON 4 — DISTINCT: return unique values */
SELECT DISTINCT StateCode
FROM dbo.Members
ORDER BY StateCode ASC;
GO

SELECT DISTINCT ClaimStatus
FROM dbo.Claims
ORDER BY ClaimStatus;
GO

SELECT DISTINCT ProviderType
FROM dbo.Providers
ORDER BY ProviderType;
GO

-- DISTINCT applies to the combination of all selected columns.
SELECT DISTINCT StateCode, FirstName
FROM dbo.Members
ORDER BY StateCode, FirstName;
GO

/* LESSON 5 — TOP: limit the number of returned rows */
SELECT TOP (5) *
FROM dbo.Claims;
GO

-- TOP with ORDER BY returns the five highest claim amounts.
SELECT TOP (5)
    ClaimID,
    MemberID,
    ClaimAmount,
    ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC;
GO

-- Three most recent claims.
SELECT TOP (3)
    ClaimID,
    MemberID,
    ServiceDate,
    ClaimStatus
FROM dbo.Claims
ORDER BY ServiceDate DESC;
GO

/* LESSON 6 — AGGREGATE FUNCTIONS */
SELECT COUNT(*) AS TotalClaims
FROM dbo.Claims;
GO

SELECT SUM(ClaimAmount) AS TotalClaimAmount
FROM dbo.Claims;
GO

SELECT AVG(ClaimAmount) AS AverageClaimAmount
FROM dbo.Claims;
GO

SELECT
    MIN(ClaimAmount) AS LowestClaim,
    MAX(ClaimAmount) AS HighestClaim
FROM dbo.Claims;
GO

SELECT
    COUNT(*) AS TotalClaims,
    SUM(ClaimAmount) AS TotalClaimAmount
FROM dbo.Claims;
GO

/* LESSON 7 — GROUP BY: summarize rows by category */
SELECT
    ClaimStatus,
    COUNT(*) AS TotalClaims
FROM dbo.Claims
GROUP BY ClaimStatus;
GO

SELECT
    ClaimStatus,
    SUM(ClaimAmount) AS TotalAmount
FROM dbo.Claims
GROUP BY ClaimStatus;
GO

SELECT
    ClaimStatus,
    COUNT(*) AS TotalClaims,
    SUM(ClaimAmount) AS TotalAmount,
    AVG(ClaimAmount) AS AverageAmount
FROM dbo.Claims
GROUP BY ClaimStatus
ORDER BY TotalClaims DESC;
GO

/* LESSON 8 — HAVING: filter grouped results */
SELECT
    ClaimStatus,
    COUNT(*) AS TotalClaims
FROM dbo.Claims
GROUP BY ClaimStatus
HAVING COUNT(*) > 3;
GO

SELECT
    ClaimStatus,
    SUM(ClaimAmount) AS TotalAmount
FROM dbo.Claims
GROUP BY ClaimStatus
HAVING SUM(ClaimAmount) > 500;
GO

SELECT
    ClaimStatus,
    COUNT(*) AS TotalClaims,
    SUM(ClaimAmount) AS TotalAmount
FROM dbo.Claims
WHERE ServiceDate >= '2025-01-01'
  AND ServiceDate < '2026-01-01'
GROUP BY ClaimStatus
HAVING COUNT(*) > 3;
GO

/* LESSON 9 — JOIN: combine related tables */
-- Members joined to Claims using MemberID.
SELECT
    m.MemberID,
    m.FirstName,
    m.LastName,
    c.ClaimID,
    c.ClaimAmount,
    c.ClaimStatus
FROM dbo.Members AS m
INNER JOIN dbo.Claims AS c
    ON m.MemberID = c.MemberID;
GO

-- Filter the joined result to one member.
SELECT
    m.FirstName,
    m.LastName,
    c.ClaimID,
    c.ClaimAmount,
    c.ClaimStatus
FROM dbo.Members AS m
INNER JOIN dbo.Claims AS c
    ON m.MemberID = c.MemberID
WHERE m.FirstName = 'Jordan';
GO

-- Three-table JOIN: Members + Claims + Providers.
SELECT
    m.FirstName,
    m.LastName,
    c.ClaimID,
    c.ClaimAmount,
    c.ClaimStatus,
    p.ProviderName,
    p.ProviderType
FROM dbo.Members AS m
INNER JOIN dbo.Claims AS c
    ON m.MemberID = c.MemberID
INNER JOIN dbo.Providers AS p
    ON c.ProviderID = p.ProviderID;
GO

/* LESSON 10 — INSERT, UPDATE, DELETE
   See 03_lesson_10_dml_and_transactions.sql for the full safe exercise.
*/
