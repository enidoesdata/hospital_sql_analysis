USE hospital;

-- Check 1: what period does the data cover?
SELECT MIN(start) AS first_visit, MAX(start) AS last_visit
FROM encounters;

-- Check 2: does any visit end before it starts?
SELECT COUNT(*) AS bad_dates
FROM encounters
WHERE stop < start;

-- Check 3: how many visits have no reason recorded?
SELECT COUNT(*) AS total_visits,
       COUNT(*) - COUNT(reasondescription) AS missing_reason
FROM encounters;