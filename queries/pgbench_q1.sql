-- pgbench script for Query 1 (window function variant)
SELECT
    date_trunc('day', o.created_at) AS day,
    SUM(o.amount) AS total_revenue,
    SUM(SUM(o.amount)) OVER (ORDER BY date_trunc('day', o.created_at)) AS cumulative_revenue
FROM orders o
GROUP BY day
ORDER BY day;
