-- !RUN THE BUILD FILE BEFORE RUNNING THESE QUERIES!
USE [Uniforms];


-- Query 1: Shows every row and column in the Countries table.
SELECT *
FROM [Countries];


-- Query 2: Creates a copy of the UniformPatterns table named UniformPatternsCopy, adds three rows, then shows the copy.
DROP TABLE IF EXISTS [UniformPatternsCopy]; -- If the copy has already been created, get rid of the pre-existing table and make a new copy.

SELECT *
INTO [UniformPatternsCopy]
FROM [UniformPatterns];

INSERT INTO [UniformPatternsCopy]
	([PatternID], [UniformPatternShort], [PatternName], [ArmedForces], [CountryID])
VALUES
	(17, 'UCP', 'Universal Camouflage Pattern', 'United States Army', '1'),
	(18, 'NWUI', 'Navy Working Uniform Type 1', 'United States Navy', '1'),
	(19, 'FLORA', 'Flora Pattern', 'Russian Armed Forces', '4');

SELECT *
FROM [UniformPatternsCopy];


-- Query 3: Shows the uniform patterns that start and end with an 'M'.
SELECT [UniformPatternShort]
FROM [UniformPatterns]
WHERE [UniformPatternShort] LIKE 'M%M';


-- Query 4: Grab only the year from the adoption date in the Adoption table, name the column 'AdoptionYear'
SELECT DATEPART(YYYY, [AdoptionDate]) AS [AdoptionYear]
FROM [Adoption];


-- Query 5: Update the data in the UniformPatternsCopy table that was created in query 2; change the CountryID if its military has Mexican in it.
-- Query 2 must be ran first in order for the UniformPatternsCopy table to exist.
/*
SELECT [CountryID]
FROM [UniformPatternsCopy]
WHERE [ArmedForces] LIKE '%Mexican%';
*/
-- The commented out query above can be used to check what the UPDATE statement will change.

UPDATE [UniformPatternsCopy]
SET [CountryID] = 1
WHERE [ArmedForces] LIKE '%Mexican%';

SELECT *
FROM [UniformPatternsCopy]


-- Query 6: Shows columns from both the Adoption table and the Countries table with an Inner Join.
SELECT 
	[a].[AdoptionID],
	[a].[PatternID],
	[a].[AdoptionDate],
	[a].[CountryID],
	[c].[CountryShort],
	[c].[CountryLong],
	[c].[Capital]
FROM [Adoption] AS [a]
	JOIN [Countries] AS [c]
		ON [a].[CountryID] = [c].[CountryID]
ORDER BY [a].[AdoptionID];


-- Query 7: Shows the country in the Countries table that has the CountryID '1' in the Adoption table.
SELECT
	[CountryID],
	[CountryShort],
	[CountryLong]
FROM [Countries]
WHERE [CountryID] IN (
	SELECT [CountryID]
	FROM [Adoption]
	WHERE [CountryID] = 1
);


-- Query 8: Shows the distinct number of PatternIDs (does not count the same PatternID twice) in the Adoption table.
SELECT DISTINCT COUNT([PatternID]) AS UniquePatterns
FROM [Adoption];


-- Query 9: Shows every row from every table in the database using an Inner Join.
SELECT [up].[PatternID], 
	[up].[UniformPatternShort],
	[up].[PatternName],
	[up].[ArmedForces],
	[c].[CountryID],
	[c].[CountryShort],
	[c].[CountryLong],
	[c].[Capital],
	[a].[AdoptionID],
	[a].[AdoptionDate]
FROM [UniformPatterns] AS [up]
	JOIN [Countries] AS [c]
		ON [c].[CountryID] = [up].[CountryID]
	JOIN [Adoption] AS [a]
		ON [a].[PatternID] = [up].[PatternID]
ORDER BY [PatternID] ASC;

/* 
Queries written by Elijah Snyder.
Build File, README.md, and Quality Assurance done by Lindon Estep.
*/