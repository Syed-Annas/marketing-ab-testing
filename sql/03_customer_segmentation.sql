
-- Pre-experiment customer balance

SELECT
    segment,
    COUNT(*) AS customers,
    ROUND(AVG(recency), 3) AS avg_recency,
    ROUND(AVG(history), 3) AS avg_history,
    ROUND(AVG(mens) * 100, 2) AS mens_pct,
    ROUND(AVG(womens) * 100, 2) AS womens_pct,
    ROUND(AVG(newbie) * 100, 2) AS newbie_pct
FROM customers
GROUP BY segment;


-- Customer segmentation by channel

SELECT
    channel,
    segment,
    COUNT(*) AS customers,
    SUM(conversion) AS conversions,
    ROUND(AVG(conversion) * 100, 3)
        AS conversion_rate,
    ROUND(AVG(spend), 3)
        AS revenue_per_customer
FROM customers
GROUP BY channel, segment
ORDER BY channel, segment;


-- Customer segmentation by recency

SELECT
    CASE
        WHEN recency <= 3 THEN '1-3 months'
        WHEN recency <= 6 THEN '4-6 months'
        WHEN recency <= 9 THEN '7-9 months'
        ELSE '10-12 months'
    END AS recency_group,

    segment,
    COUNT(*) AS customers,
    ROUND(AVG(conversion) * 100, 3)
        AS conversion_rate,
    ROUND(AVG(spend), 3)
        AS revenue_per_customer

FROM customers
GROUP BY recency_group, segment
ORDER BY recency_group, segment;
