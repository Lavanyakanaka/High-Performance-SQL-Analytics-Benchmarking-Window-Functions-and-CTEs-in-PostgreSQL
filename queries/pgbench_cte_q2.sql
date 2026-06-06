-- pgbench script for Query 2 (CTE variant)
WITH user_spend AS (
    SELECT user_id, SUM(amount) AS lifetime_spend
    FROM orders
    GROUP BY user_id
)
SELECT
    u.user_id,
    u.email,
    us.lifetime_spend,
    RANK() OVER (ORDER BY us.lifetime_spend DESC) AS lifetime_rank
FROM users u
LEFT JOIN user_spend us ON us.user_id = u.user_id
ORDER BY us.lifetime_spend DESC
LIMIT 100;
