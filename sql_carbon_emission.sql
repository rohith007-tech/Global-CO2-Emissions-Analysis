CREATE TABLE carbon_emission (
    country TEXT,
    year INTEGER,
    series TEXT,
    value NUMERIC
);
SELECT * FROM carbon_emission LIMIT 5;
ALTER TABLE carbon_emission
RENAME TO "Carbon_Emission";
ALTER TABLE "Carbon_Emission"
RENAME TO Carbon_Emission;
SELECT * FROM Carbon_Emission LIMIT 5;
ALTER TABLE Carbon_Emission
RENAME COLUMN country TO co2_emission_estimates;
-- first, I look over my dataset 
SELECT * 
FROM Carbon_Emission

-- then, I check if there are any columns that have null values. 
SELECT * 
FROM Carbon_Emission
WHERE CO2_emission_estimates IS NULL

SELECT * 
FROM Carbon_Emission
WHERE Year IS NULL

SELECT * 
FROM Carbon_Emission
WHERE Series IS NULL

SELECT * 
FROM Carbon_Emission
WHERE Value IS NULL

-- after making sure that there are no nulls in my dataset, I move to exam the smaller parts of my dataset
-- including the range of the column "Year", distinct value of the column "Series", the range of the column "Value" 
-- with different conditions. 

SELECT DISTINCT Series
FROM Carbon_Emission

SELECT MIN(Year), MAX(Year)
FROM Carbon_Emission

SELECT MIN(Value), MAX(Value)
FROM Carbon_Emission
WHERE Series = 'Emissions (thousand metric tons of carbon dioxide)'

SELECT MIN(Value), MAX(Value)
FROM Carbon_Emission
WHERE Series = 'Emissions per capita (metric tons of carbon dioxide)'

-- after checking some smaller parts of my dataset, I find out that the 'Series' column has 2 distinct values.
-- I decide to break these two values into two different tables so that I can work with them easier. 

-- firstly, I creat a new table called 'emissions' for the series 'Emissions (thousand metric tons of carbon dioxide)'

CREATE TABLE emissions
(Country varchar(50),
Year int, 
Series varchar(100), 
Value float)

-- I insert values from the 'Carbon_Emission' table where Series = 'Emissions (thousand metric tons of carbon dioxide)'
-- into the 'emissions' table that I just create.

INSERT INTO emissions
SELECT * FROM Carbon_Emission
WHERE Series = 'Emissions (thousand metric tons of carbon dioxide)'

SELECT * 
FROM emissions

-- Next, I creat a new table called 'perCapital' for the series Emissions per capita (metric tons of carbon dioxide) --- 
CREATE TABLE perCapital
(Country varchar(50),
Year int, 
Series varchar(100), 
Value float)

-- I insert values from the 'Carbon_Emission' table where Series = 'Emissions per capita (metric tons of carbon dioxide)'
-- into the 'perCapital' table that I just create

INSERT INTO perCapital
SELECT * FROM Carbon_Emission
WHERE Series = 'Emissions per capita (metric tons of carbon dioxide)'

--Now, I'm going to explore the perCapital table first 

SELECT * 
FROM perCapital

-- I want to find the data about only America. 

SELECT DISTINCT Country
FROM perCapital
WHERE COUNTRY LIKE 'U%' -- find countries that start with the letter U since there are many names for America, I'm not sure
-- which one is used in my dataset. 

-- next, I find the min and max value of Carbon Emissions per capital in America

SELECT MIN(Value) as min_value, MAX(Value) as Max_value 
FROM perCapital
WHERE Country = 'United States of America'
--- The min value is 14.606 and the max value is 20.168

SELECT Year
FROM perCapital
WHERE Country = 'United States of America'
AND Value IN (20.168, 14.606)
--- the year for the max value is 1975 and the year for the min value is 2017. 

-- next, I wanted to know the changes of emissions per capital in 2017 compared to the changes of emissions per capital in 1975 --- 
WITH value1975 AS (
    SELECT country, value AS old_value
    FROM perCapital
    WHERE year = 1975
),
value2017 AS (
    SELECT country, value AS new_value
    FROM perCapital
    WHERE year = 2017
)
SELECT
    value1975.country,
    ROUND(
        ((value2017.new_value - value1975.old_value) / value1975.old_value)::numeric,
        2
    ) AS changes
FROM value1975
INNER JOIN value2017
ON value1975.country = value2017.country
ORDER BY changes DESC;
 
---- Oman is the country that has the highest rate of increasing, which is 16.25. 
--- Dem. People's Rep. Korea has the lowest rate of decreasing, which is -0.84


-- now, I'm going to with the emissions table

SELECT * 
FROM emissions

-- I want want to know the min and max value of America -- 

SELECT * 
FROM emissions
WHERE Country = 'United States of America'

SELECT MAX(Value), Min(Value)
FROM emissions
WHERE Country = 'United States of America'

SELECT * 
FROM emissions
WHERE Value = 5703220.175 -- 2005 
OR Value = 4355839.181 -- 1975

-- finally, I want to find out which 5 countries have the highest amount of carbon emissions. 

SELECT country, SUM(value) AS sum_value
FROM emissions
GROUP BY country
ORDER BY sum_value DESC
LIMIT 5;









