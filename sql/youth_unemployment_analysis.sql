-- ============================================================
-- GLOBAL YOUTH UNEMPLOYMENT ANALYSIS (2010-2014)
-- SQL analysis: Questions 1-7
-- Database: youth_unemployment
-- Table: youth_rates
--
-- Columns: country_name, country_code, year,
--          youth_unemployment_rate
--
-- Note: The source extract contains countries/economies and
-- regional aggregates. These queries include all rows, following
-- the project guide's starter approach. Review aggregate handling
-- before describing rankings as country-only results.
-- ============================================================

USE youth_unemployment;

-- Q1. Top 10 youth unemployment rates in 2014
SELECT country_name, country_code, youth_unemployment_rate
FROM youth_rates
WHERE year = 2014
  AND youth_unemployment_rate IS NOT NULL
ORDER BY youth_unemployment_rate DESC
LIMIT 10;


-- Q2. Bottom 10 youth unemployment rates in 2014
SELECT country_name, country_code, youth_unemployment_rate
FROM youth_rates
WHERE year = 2014
  AND youth_unemployment_rate IS NOT NULL
ORDER BY youth_unemployment_rate ASC
LIMIT 10;


-- Q3. Average youth unemployment rate by year
SELECT
    year,
    ROUND(AVG(youth_unemployment_rate), 2) AS average_rate
FROM youth_rates
WHERE youth_unemployment_rate IS NOT NULL
GROUP BY year
ORDER BY year;


-- Q4. Countries/entities with a 2014 rate above the dataset-wide
-- 2014 average
SELECT country_name, country_code, youth_unemployment_rate
FROM youth_rates
WHERE year = 2014
  AND youth_unemployment_rate > (
      SELECT AVG(youth_unemployment_rate)
      FROM youth_rates
      WHERE year = 2014
        AND youth_unemployment_rate IS NOT NULL
  )
ORDER BY youth_unemployment_rate DESC;


-- Q5. Ten largest increases between 2010 and 2014
-- Positive change means the rate increased.
SELECT
    country_name,
    country_code,
    rate_2010,
    rate_2014,
    ROUND(rate_2014 - rate_2010, 2) AS change_2010_2014
FROM (
    SELECT
        country_name,
        country_code,
        MAX(CASE WHEN year = 2010 THEN youth_unemployment_rate END) AS rate_2010,
        MAX(CASE WHEN year = 2014 THEN youth_unemployment_rate END) AS rate_2014
    FROM youth_rates
    WHERE year IN (2010, 2014)
    GROUP BY country_name, country_code
) AS country_changes
WHERE rate_2010 IS NOT NULL
  AND rate_2014 IS NOT NULL
ORDER BY change_2010_2014 DESC
LIMIT 10;


-- Q6. Ten largest declines between 2010 and 2014
-- Negative change means the rate declined; most negative first.
SELECT
    country_name,
    country_code,
    rate_2010,
    rate_2014,
    ROUND(rate_2014 - rate_2010, 2) AS change_2010_2014
FROM (
    SELECT
        country_name,
        country_code,
        MAX(CASE WHEN year = 2010 THEN youth_unemployment_rate END) AS rate_2010,
        MAX(CASE WHEN year = 2014 THEN youth_unemployment_rate END) AS rate_2014
    FROM youth_rates
    WHERE year IN (2010, 2014)
    GROUP BY country_name, country_code
) AS country_changes
WHERE rate_2010 IS NOT NULL
  AND rate_2014 IS NOT NULL
  AND rate_2014 < rate_2010
ORDER BY change_2010_2014 ASC
LIMIT 10;


-- Q7. Each country's highest and lowest rate across 2010-2014
SELECT
    country_name,
    country_code,
    ROUND(MAX(youth_unemployment_rate), 2) AS highest_rate,
    ROUND(MIN(youth_unemployment_rate), 2) AS lowest_rate
FROM youth_rates
WHERE year BETWEEN 2010 AND 2014
  AND youth_unemployment_rate IS NOT NULL
GROUP BY country_name, country_code
ORDER BY highest_rate DESC;


-- End of Questions 1-7.
-- Questions 8 onward are intentionally not included.
