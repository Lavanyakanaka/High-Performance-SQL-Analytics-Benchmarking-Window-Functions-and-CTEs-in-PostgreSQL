WITH daily_revenue AS (
    SELECT
        gs::date AS day,
        COALESCE(SUM(o.amount), 0)::numeric(18,2) AS daily_revenue
    FROM generate_series(CURRENT_DATE - 89, CURRENT_DATE, INTERVAL '1 day') AS gs
    LEFT JOIN orders o
        ON o.created_at::date = gs::date
    GROUP BY gs::date
),
rolling AS (
    SELECT
        d1.day,
        d1.daily_revenue,
        (
            SELECT ROUND(AVG(d2.daily_revenue), 2)::numeric(18,2)
            FROM daily_revenue AS d2
            WHERE d2.day BETWEEN d1.day - 6 AND d1.day
        ) AS rolling_7d_avg
    FROM daily_revenue AS d1
)
SELECT
    day,
    daily_revenue,
    rolling_7d_avg
FROM rolling
ORDER BY day;
