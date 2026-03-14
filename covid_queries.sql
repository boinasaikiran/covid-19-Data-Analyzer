-- ============================================================
-- covid_queries.sql
-- COVID-19 Data Analyzer — Useful SQL Query Reference
-- ============================================================
-- Run these directly in DB Browser for SQLite, DBeaver,
-- or via Python: pd.read_sql_query(sql, conn)
-- ============================================================


-- ────────────────────────────────────────────
-- 1. BASIC EXPLORATION
-- ────────────────────────────────────────────

-- Total number of records
SELECT COUNT(*) AS total_records FROM covid;

-- All unique countries
SELECT DISTINCT Country FROM covid ORDER BY Country;

-- Date range of the dataset
SELECT MIN(Date) AS start_date, MAX(Date) AS end_date FROM covid;

-- Latest snapshot per country
SELECT Country, MAX(Date) AS latest_date,
       MAX(Confirmed) AS Confirmed,
       MAX(Deaths)    AS Deaths,
       MAX(Recovered) AS Recovered
FROM covid
GROUP BY Country
ORDER BY Confirmed DESC;


-- ────────────────────────────────────────────
-- 2. DEATH & RECOVERY RATES
-- ────────────────────────────────────────────

-- Death rate per country (%)
SELECT Country,
       MAX(Confirmed)  AS Total_Confirmed,
       MAX(Deaths)     AS Total_Deaths,
       ROUND(MAX(Deaths) * 100.0 / MAX(Confirmed), 2) AS Death_Rate_Pct
FROM covid
GROUP BY Country
ORDER BY Death_Rate_Pct DESC;

-- Recovery rate per country (%)
SELECT Country,
       MAX(Confirmed)  AS Total_Confirmed,
       MAX(Recovered)  AS Total_Recovered,
       ROUND(MAX(Recovered) * 100.0 / MAX(Confirmed), 2) AS Recovery_Rate_Pct
FROM covid
GROUP BY Country
ORDER BY Recovery_Rate_Pct DESC;


-- ────────────────────────────────────────────
-- 3. TREND ANALYSIS
-- ────────────────────────────────────────────

-- Monthly confirmed cases for a specific country (change 'India' as needed)
SELECT strftime('%Y-%m', Date) AS Month,
       MAX(Confirmed) AS Total_Confirmed
FROM covid
WHERE Country = 'India'
GROUP BY Month
ORDER BY Month;

-- Monthly new cases (difference between months) — USA
SELECT Month,
       Total_Confirmed,
       Total_Confirmed - LAG(Total_Confirmed) OVER (ORDER BY Month) AS New_Cases
FROM (
    SELECT strftime('%Y-%m', Date) AS Month,
           MAX(Confirmed) AS Total_Confirmed
    FROM covid
    WHERE Country = 'USA'
    GROUP BY Month
)
ORDER BY Month;

-- Countries with fastest early growth (March 2020 vs Jan 2020)
SELECT c1.Country,
       c1.Confirmed AS Confirmed_March,
       c2.Confirmed AS Confirmed_Jan,
       (c1.Confirmed - c2.Confirmed) AS Growth
FROM (SELECT Country, MAX(Confirmed) AS Confirmed
      FROM covid WHERE Date LIKE '2020-03%' GROUP BY Country) c1
JOIN (SELECT Country, MAX(Confirmed) AS Confirmed
      FROM covid WHERE Date LIKE '2020-01%' GROUP BY Country) c2
ON c1.Country = c2.Country
ORDER BY Growth DESC;


-- ────────────────────────────────────────────
-- 4. PEAK ANALYSIS
-- ────────────────────────────────────────────

-- Peak active cases per country with date
SELECT Country,
       MAX(Active) AS Peak_Active_Cases,
       Date        AS Peak_Date
FROM covid
GROUP BY Country
ORDER BY Peak_Active_Cases DESC;

-- Worst month globally (highest confirmed increment)
SELECT strftime('%Y-%m', Date) AS Month,
       SUM(Confirmed) AS Total_Global_Confirmed
FROM (
    SELECT Country, Date, MAX(Confirmed) AS Confirmed
    FROM covid
    GROUP BY Country, strftime('%Y-%m', Date)
)
GROUP BY Month
ORDER BY Total_Global_Confirmed DESC
LIMIT 10;


-- ────────────────────────────────────────────
-- 5. GLOBAL SUMMARY
-- ────────────────────────────────────────────

-- Overall global stats
SELECT
    SUM(max_confirmed) AS Global_Confirmed,
    SUM(max_deaths)    AS Global_Deaths,
    SUM(max_recovered) AS Global_Recovered,
    ROUND(SUM(max_deaths) * 100.0 / SUM(max_confirmed), 2) AS Global_Death_Rate_Pct
FROM (
    SELECT Country,
           MAX(Confirmed) AS max_confirmed,
           MAX(Deaths)    AS max_deaths,
           MAX(Recovered) AS max_recovered
    FROM covid
    GROUP BY Country
);

-- Top 5 countries by confirmed cases
SELECT Country, MAX(Confirmed) AS Total_Confirmed
FROM covid
GROUP BY Country
ORDER BY Total_Confirmed DESC
LIMIT 5;

-- Countries where Deaths > 100,000
SELECT Country, MAX(Deaths) AS Total_Deaths
FROM covid
GROUP BY Country
HAVING Total_Deaths > 100000
ORDER BY Total_Deaths DESC;


-- ────────────────────────────────────────────
-- 6. COMPARISON QUERIES
-- ────────────────────────────────────────────

-- Side-by-side comparison: India vs USA (latest)
SELECT Country, MAX(Confirmed) AS Confirmed,
       MAX(Deaths) AS Deaths,
       MAX(Recovered) AS Recovered,
       ROUND(MAX(Deaths)*100.0/MAX(Confirmed),2) AS Death_Rate
FROM covid
WHERE Country IN ('India', 'USA')
GROUP BY Country;

-- Ranking countries by confirmed cases
SELECT
    RANK() OVER (ORDER BY MAX(Confirmed) DESC) AS Rank,
    Country,
    MAX(Confirmed) AS Total_Confirmed
FROM covid
GROUP BY Country;
