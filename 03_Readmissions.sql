USE hospital;

WITH visits AS (
    SELECT patient, stop,
           LEAD(start) OVER (PARTITION BY patient ORDER BY start) AS next_start
    FROM encounters
    WHERE encounterclass = 'inpatient'
)
SELECT COUNT(*) AS inpatient_visits,
       COUNT(CASE WHEN next_start <= DATEADD(DAY, 30, stop) THEN 1 END) AS readmissions,
       COUNT(DISTINCT patient) AS inpatients,
       COUNT(DISTINCT CASE WHEN next_start <= DATEADD(DAY, 30, stop) THEN patient END) AS patients_readmitted
FROM visits;

-- Patients with the most readmissions
WITH visits AS (
    SELECT patient, stop,
           LEAD(start) OVER (PARTITION BY patient ORDER BY start) AS next_start
    FROM encounters
    WHERE encounterclass = 'inpatient'
)
SELECT TOP 10
       patient,
       COUNT(*) AS readmissions
FROM visits
WHERE next_start <= DATEADD(DAY, 30, stop)
GROUP BY patient
ORDER BY readmissions DESC;