USE hospital;

SELECT YEAR(start) AS visit_year,
       COUNT(*) AS total_visits
FROM encounters
GROUP BY YEAR(start)
ORDER BY visit_year;

-- Visits by type
SELECT encounterclass AS visit_type,
       COUNT(*) AS total_visits,
       CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,1)) AS percentage
FROM encounters
GROUP BY encounterclass
ORDER BY total_visits DESC;

-- Average length of visit by type
SELECT encounterclass AS visit_type,
       COUNT(*) AS total_visits,
       CAST(AVG(DATEDIFF(MINUTE, start, stop) / 60.0) AS DECIMAL(10,1)) AS avg_hours
FROM encounters
GROUP BY encounterclass
ORDER BY avg_hours DESC;