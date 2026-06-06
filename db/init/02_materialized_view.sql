DROP MATERIALIZED VIEW IF EXISTS daily_revenue_stats;

CREATE MATERIALIZED VIEW daily_revenue_stats AS
WITH daily_revenue AS (
    SELECT
        gs::date AS day,
        COALESCE(SUM(o.amount), 0)::numeric(18,2) AS daily_revenue
    FROM generate_series(CURRENT_DATE - 89, CURRENT_DATE, INTERVAL '1 day') AS gs
    LEFT JOIN orders o
        ON o.created_at::date = gs::date
    GROUP BY gs::date
)
SELECT
    day,
    daily_revenue,
    ROUND(AVG(daily_revenue) OVER (
        ORDER BY day
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2)::numeric(18,2) AS rolling_7d_avg
FROM daily_revenue
ORDER BY day;
