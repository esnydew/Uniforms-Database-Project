CREATE DATABASE Uniforms;
GO
USE Uniforms;
GO

CREATE TABLE Countries (
    CountryID     int          PRIMARY KEY,
    CountryShort  varchar(30)  NOT NULL,
    CountryLong   varchar(100) NOT NULL,
    Capital       varchar(100) NULL
);

CREATE TABLE UniformPatterns (
    PatternID             int          PRIMARY KEY,
    UniformPatternShort   varchar(30)  NOT NULL,
    PatternName           varchar(150) NOT NULL,
    ArmedForces           varchar(100) NOT NULL,
    CountryID             int          NOT NULL
        FOREIGN KEY REFERENCES Countries(CountryID)
);

CREATE TABLE Adoption (
    AdoptionID   int  PRIMARY KEY,
    PatternID    int  NOT NULL
        FOREIGN KEY REFERENCES UniformPatterns(PatternID),
    AdoptionDate date NOT NULL,
    CountryID    int  NOT NULL
        FOREIGN KEY REFERENCES Countries(CountryID)
);
GO

INSERT INTO Countries (CountryID, CountryShort, CountryLong, Capital) VALUES
(1, 'US', 'United States', 'Washington DC'),
(2, 'MX', 'Mexico', 'Mexico City'),
(3, 'JP', 'Japan', 'Tokyo'),
(4, 'RU', 'Russia', 'Moscow'),
(5, 'KR', 'South Korea', 'Seoul'),
(6, 'KP', 'North Korea', 'Pyongyang');

INSERT INTO UniformPatterns
    (PatternID, UniformPatternShort, PatternName, ArmedForces, CountryID)
VALUES
(1,  'OCP',      'Operational Camouflage Pattern', 'United States Army', 1),
(2,  'AOR2',     'Navy Working Uniform Type III', 'United States Navy', 1),
(3,  'MARPATW',  'MARPAT Woodland', 'United States Marine Corps', 1),
(4,  'MARPATD',  'MARPAT Desert', 'United States Marine Corps', 1),
(5,  'OCP',      'Operational Camouflage Pattern', 'United States Air Force', 1),
(6,  'OCP',      'Operational Camouflage Pattern', 'United States Space Force', 1),
(7,  'TYPEII',   'Type II Camouflage', 'Japan Self-Defense Forces', 3),
(8,  'EMR',      'Digital Flora', 'Russian Armed Forces', 4),
(9,  'MULTICAM', 'Multicam-style pattern', 'Russian Armed Forces', 4),
(10, 'GRANB',    'Granite B digital camouflage', 'Republic of Korea Army', 5),
(11, 'WAVE',     'Wave pattern (Marine digital)', 'Republic of Korea Marine Corps', 5),
(12, 'BLUEDIG',  'Blue digital camouflage', 'Republic of Korea Navy', 5),
(13, 'WOODLAND', 'Woodland camouflage (name not officially confirmed)', 'Korean People''s Army', 6),
(14, 'DIGITAL',  'Digital camouflage (pattern name unconfirmed)', 'Korean People''s Army', 6),
(15, 'TE3',      'Transitional Stereographic TE-3', 'Mexican Army', 2),
(16, 'TE3A',     'Transitional Stereographic TE-3A', 'Mexican Air Force', 2);

INSERT INTO Adoption (AdoptionID, PatternID, AdoptionDate, CountryID) VALUES
(1,  1,  '2015-07-01', 1),
(2,  2,  '2010-01-01', 1),
(3,  3,  '2002-01-17', 1),
(4,  4,  '2002-01-17', 1),
(5,  5,  '2018-01-01', 1),
(6,  6,  '2019-12-20', 1),
(7,  7,  '1991-01-01', 3),
(8,  8,  '2008-01-01', 4),
(9,  9,  '2023-01-01', 4),
(10, 10, '2010-01-01', 5),
(11, 11, '2010-01-01', 5),
(12, 12, '2021-05-01', 5),
(13, 13, '2010-12-01', 6),
(14, 14, '2020-01-01', 6),
(15, 15, '2023-02-19', 2),
(16, 16, '2024-07-15', 2);
GO

SELECT * FROM Countries;
SELECT * FROM UniformPatterns;
SELECT * FROM Adoption;

SELECT *
FROM Countries
JOIN Adoption
    ON Countries.CountryID = Adoption.CountryID
JOIN UniformPatterns
    ON Adoption.PatternID = UniformPatterns.PatternID
    AND Countries.CountryID = UniformPatterns.CountryID;
GO