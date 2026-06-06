-- pgbench script for Query 1 (CTE variant)
WITH daily AS (
    SELECT date_trunc('day', created_at) AS day, SUM(amount) AS total_revenue
    FROM orders
    GROUP BY day
)
SELECT
    day,
    total_revenue,
    SUM(total_revenue) OVER (ORDER BY day) AS cumulative_revenue
FROM daily
ORDER BY day;
