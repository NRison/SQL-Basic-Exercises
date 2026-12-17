USE SQL_Basics_Refresher;
GO

/* ======================
	LESSON 1 EXERCISES:SELECT
==============================  */


SELECT FirstName, LastName
FROM dbo.Members;

SELECT *
FROM dbo.Members;

SELECT MemberID, FirstName
FROM dbo.Members;

SELECT MemberID, FirstName, StateCode
FROM dbo.Members;

/* ======================
	LESSON 2 EXERCISES:WHERE
==============================  */


SELECT
	MemberID,
	FirstName,
	LastName,
	StateCode
FROM dbo.Members
WHERE StateCode = 'NY';

SELECT *
FROM dbo.Members
WHERE StateCode = 'NY'
AND FirstName = 'Jordan';

SELECT *
FROM dbo.Members
WHERE StateCode = 'NY'
OR StateCode = 'NJ';

SELECT *
FROM dbo.Members
WHERE StateCode = 'NY'
AND 
(
	FirstName = 'Jordan' 
	OR FirstName = 'Quinn'
);


/* ======================
	LESSON 3 EXERCISES:ORDER BY
==============================  */

USE SQL_Basics_Refresher;
GO

SELECT
	ClaimID,
	MemberID,
	ServiceDate,
	ClaimAmount,
	ClaimStatus
FROM dbo.Claims

ORDER BY ServiceDate ASC;

SELECT
	ClaimID,
	MemberID,
	ServiceDate,
	ClaimAmount,
	ClaimStatus
FROM dbo.Claims
ORDER BY ServiceDate DESC;

SELECT
	ClaimID,
	MemberID,
	ClaimAmount,
	ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC;

SELECT
	ClaimID,
	MemberID,
	ClaimStatus,
	ClaimAmount
FROM dbo.Claims
ORDER BY
	ClaimStatus ASC,
	ClaimAmount DESC;


SELECT
	ClaimID,
	MemberID,
	ServiceDate,
	ClaimAmount,
	ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC, ServiceDate DESC;


SELECT
    ClaimID,
    MemberID,
    ClaimAmount
FROM dbo.Claims
ORDER BY ClaimAmount DESC;


/* ======================
	LESSON 4 EXERCISES:DISTINCT
==============================  */

SELECT DISTINCT StateCode
FROM dbo.Members
ORDER BY StateCode ASC;

SELECT DISTINCT ClaimStatus
FROM dbo.Claims;

SELECT DISTINCT ProviderType
FROM dbo.Providers
ORDER BY ProviderType;

SELECT DISTINCT StateCode,FirstName
FROM dbo.Members;


/* ======================
	LESSON 5 EXERCISES:TOP
==============================  */

SELECT TOP 5*
FROM dbo.Claims;


SELECT TOP 5
	ClaimID,
	MemberID,
	ClaimAmount,
	ClaimStatus
FROM dbo.Claims
ORDER BY ClaimAmount DESC;


SELECT TOP 3
	ClaimID,
	MemberID,
	ServiceDate,
	ClaimStatus
FROM dbo.Claims
ORDER BY ServiceDate DESC;

/* ======================
	LESSON 6 EXERCISES:AGGREGATE FUNCTIONS
==============================  */

SELECT COUNT (*) AS TotalClaims
FROM dbo.Claims;

SELECT SUM(ClaimAmount) AS TotalClaimAmount
FROM dbo.Claims;


SELECT AVG(ClaimAmount) AS AverageClaimAmount
FROM dbo.Claims;

SELECT
	MIN(ClaimAmount) AS LowestClaim,
	MAX(ClaimAmount) AS HighestClaim

FROM dbo.Claims;

SELECT 
   COUNT(*) AS TotalClaims,   
   SUM(ClaimAmount) AS TotalClaimAmount
FROM dbo.Claims;    


/* ======================
	LESSON 7 EXERCISES:GROUP BY
==============================  */

SELECT 
	ClaimStatus,
	Count(*) AS TotalClaims
FROM dbo.Claims
GROUP BY ClaimStatus;

SELECT
	ClaimStatus,
	SUM(ClaimAmount) AS TotalAmount
FROM dbo.Claims
GROUP BY ClaimStatus;

SELECT 
	ClaimStatus,
	COUNT(*) AS TotalClaims,
	SUM(ClaimAmount) AS TotalAmount,
	AVG (ClaimAmount) AS AverageAmount
FROM dbo.Claims
GROUP BY ClaimStatus
ORDER BY TotalClaims DESC;

SELECT
          COUNT(*) AS TotalClaims,
          SUM(ClaimAmount) AS TotalDollarAmount
FROM dbo.Claims
GROUP BY ClaimStatus
ORDER BY TotalClaims DESC;


SELECT
    ClaimStatus,
    COUNT(*) AS TotalClaims,
    SUM(ClaimAmount) AS TotalDollarAmount
FROM dbo.Claims
GROUP BY ClaimStatus
ORDER BY TotalClaims DESC;


/* ======================
	LESSON 8 EXERCISES:HAVING
==============================  */

SELECT
	ClaimStatus,
	COUNT(*) AS TotalClaims

FROM dbo.Claims
GROUP BY ClaimStatus
HAVING COUNT(*) > 3;

SELECT
	ClaimStatus,
	SUM(ClaimAmount) AS TotalAmount
FROM dbo.Claims
GROUP BY ClaimStatus
HAVING SUM(ClaimAmount) > 500;

SELECT
	ClaimStatus,
	COUNT(*) AS TotalClaims,
	SUM(ClaimAmount) AS TotalAmount
FROM dbo.Claims
WHERE ServiceDate >= '2025-01-01'
	AND ServiceDate < '2026-01-01'
GROUP BY ClaimStatus
HAVING COUNT(*) >3;

/* ======================
	LESSON 9 EXERCISES:JOIN
==============================  */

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

	/* ======================
	LESSON 10 EXERCISES:INSERT, UPDATE AND DELETE
==============================  */

INSERT INTO dbo.Members
	(MemberID, FirstName, LastName, DateOfBirth,StateCode)
VALUES
	(1011, 'Chris', 'Anderson', '1995-06-15', 'NY');

SELECT *
FROM dbo.Members
WHERE MemberID = 1011;

UPDATE dbo.Members
SET StateCode = 'NJ'
WHERE MemberID = 1011;

SELECT *
FROM dbo.Members
WHERE MemberID = 1011;


DELETE FROM dbo.Members
WHERE MemberID = 1011;

SELECT *
FROM dbo.Members
WHERE MemberID = 1011;

BEGIN TRANSACTION;

INSERT INTO dbo.Members
	(MemberID, FirstName, LastName, DateOfBirth, StateCode)
VALUES
	(1012, 'Jamie', 'Morgan', '1992-04-20', 'CT');

UPDATE dbo.Members
SET StateCode = 'NY'
WHERE MemberID = 1012;

SELECT *
FROM dbo.Members
WHERE MemberID = 1012;

ROLLBACK TRANSACTION;

SELECT *
FROM dbo.Members
WHERE MemberID =1012;


USE SQL_Basics_Refresher;
GO

BEGIN TRANSACTION;

INSERT INTO dbo.Members
    (MemberID, FirstName, LastName, DateOfBirth, StateCode)
VALUES
    (1013, 'Alex', 'Morgan', '1993-08-12', 'CT');

UPDATE dbo.Members
SET StateCode = 'NY'
WHERE MemberID = 1013;

-- Verify the changes before rollback
SELECT *
FROM dbo.Members
WHERE MemberID = 1013;

-- Undo the changes
ROLLBACK TRANSACTION;

-- Verify the record no longer exists
SELECT *
FROM dbo.Members
WHERE MemberID = 1013;


SELECT *
FROM dbo.Members
WHERE MemberID = 1013;