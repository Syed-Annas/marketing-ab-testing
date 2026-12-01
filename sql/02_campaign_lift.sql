
WITH metrics AS (
    SELECT
        segment,
        COUNT(*) AS customers,
        AVG(conversion) AS conversion_rate,
        AVG(spend) AS revenue_per_customer
    FROM customers
    GROUP BY segment
),

control AS (
    SELECT *
    FROM metrics
    WHERE segment = 'No E-Mail'
)

SELECT
    m.segment,

    ROUND(m.conversion_rate * 100, 3)
        AS conversion_rate_pct,

    ROUND(
        (m.conversion_rate - c.conversion_rate) * 100,
        3
    ) AS absolute_lift_pp,

    ROUND(
        (m.conversion_rate - c.conversion_rate)
        / NULLIF(c.conversion_rate, 0) * 100,
        2
    ) AS relative_lift_pct,

    ROUND(
        m.revenue_per_customer - c.revenue_per_customer,
        3
    ) AS incremental_revenue_per_customer,

    ROUND(
        (m.revenue_per_customer - c.revenue_per_customer)
        * m.customers,
        2
    ) AS estimated_incremental_revenue

FROM metrics m
CROSS JOIN control c
WHERE m.segment != 'No E-Mail';
