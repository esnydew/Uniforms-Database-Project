# Uniforms Database Project

&#x20;

## Project: Uniforms database  

## Collaborators: Lindon Estep and Elijah Snyder

&#x20;

### Project Overview

&#x20;

The Uniforms database stores information about countries, military uniform patterns, the armed forces that use them, and the dates those patterns were adopted. It uses three related tables: Countries, UniformPatterns, and Adoption.

&#x20;

##### Database Tables

&#x20;

###### Countries

&#x20;

Stores one record for each country.

&#x20;

CountryID: Primary key identifying the country  

CountryShort: Country abbreviation, such as US or JP  

CountryLong: Full country name  

Capital: Country's capital city

&#x20;

###### UniformPatterns

&#x20;

Stores uniform pattern and armed forces information.

&#x20;

PatternID: Primary key identifying the pattern record  

UniformPatternShort: Abbreviation for the uniform pattern  

PatternName: Full or descriptive pattern name  

ArmedForces: Armed force or service associated with the pattern  

CountryID: Foreign key linking the pattern to a country

&#x20;

###### Adoption

&#x20;

Stores the adoption date for a pattern in a country.

&#x20;

AdoptionID: Primary key identifying the adoption record  

CountryID: Foreign key linking the record to a country  

PatternID: Foreign key linking the record to a uniform pattern  

AdoptionDate: Date associated with the pattern's adoption

&#x20;

##### Relationships

&#x20;

UniformPatterns.CountryID references Countries.CountryID.  

Adoption.CountryID references Countries.CountryID.  

Adoption.PatternID references UniformPatterns.PatternID.

&#x20;

The foreign keys help ensure that each pattern and adoption record refers to existing country and pattern records. CountryID appears in both UniformPatterns and Adoption; when adding data, the country values in both places should agree.

&#x20;

##### Example Query

&#x20;

This query displays each adoption with its country and uniform pattern:

&#x20;

SELECT

&#x20;   Countries.CountryLong,

&#x20;   UniformPatterns.UniformPatternShort,

&#x20;   UniformPatterns.PatternName,

&#x20;   UniformPatterns.ArmedForces,

&#x20;   Adoption.AdoptionDate

FROM Countries

JOIN Adoption

&#x20;   ON Countries.CountryID = Adoption.CountryID

JOIN UniformPatterns

&#x20;   ON Adoption.PatternID = UniformPatterns.PatternID

&#x20;   AND Countries.CountryID = UniformPatterns.CountryID;

&#x20;

##### Running the Project

&#x20;

1\. Open the SQL script in SQL Server Management Studio.

2\. Run the database creation and table creation statements in the build file.

3\. Insert the country, uniform pattern, and adoption records.

4\. Run the example query or the SELECT statements to view the data.

&#x20;

Run the creation script in a fresh SQL Server database. If the Uniforms database or its tables already exist, the CREATE DATABASE or CREATE TABLE statements may report that they already exist.

&#x20;

##### Data Note

&#x20;

Some adoption dates in the sample data are estimates or placeholders where an exact adoption date was not established. Treat those values as sample project data, not verified historical dates.

