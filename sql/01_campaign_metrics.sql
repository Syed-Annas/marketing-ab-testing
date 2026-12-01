
SELECT
    segment,
    COUNT(*) AS total_customers,
    SUM(visit) AS visitors,
    SUM(conversion) AS conversions,
    AVG(visit) AS visit_rate,
    AVG(conversion) AS conversion_rate,
    SUM(spend) AS total_revenue,
    AVG(spend) AS revenue_per_customer,
    SUM(spend) / NULLIF(SUM(conversion), 0)
        AS spend_per_purchaser
FROM customers
GROUP BY segment
ORDER BY conversion_rate DESC;
