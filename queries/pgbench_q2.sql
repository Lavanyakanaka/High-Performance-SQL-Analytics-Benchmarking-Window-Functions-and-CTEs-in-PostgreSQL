-- pgbench script for Query 2 (window function variant)
SELECT
    u.user_id,
    u.email,
    SUM(o.amount) AS lifetime_spend,
    RANK() OVER (ORDER BY SUM(o.amount) DESC) AS lifetime_rank
FROM users u
LEFT JOIN orders o
  ON o.user_id = u.user_id
GROUP BY u.user_id, u.email
ORDER BY lifetime_spend DESC
LIMIT 100;
