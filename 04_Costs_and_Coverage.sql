USE hospital;

-- Share of claim costs covered, by payer
SELECT p.name AS payer,
       COUNT(*) AS visits,
       SUM(e.total_claim_cost) AS total_billed,
       SUM(e.payer_coverage) AS total_covered,
       CAST(100.0 * SUM(e.payer_coverage) / SUM(e.total_claim_cost) AS DECIMAL(5,1)) AS percent_covered
FROM encounters AS e
JOIN payers AS p ON e.payer = p.id
GROUP BY p.name
ORDER BY percent_covered DESC;

-- Top 10 most common procedures and their average cost
SELECT TOP 10
       description AS procedure_name,
       COUNT(*) AS times_done,
       CAST(AVG(base_cost) AS DECIMAL(10,2)) AS avg_cost
FROM procedures
GROUP BY description
ORDER BY times_done DESC;