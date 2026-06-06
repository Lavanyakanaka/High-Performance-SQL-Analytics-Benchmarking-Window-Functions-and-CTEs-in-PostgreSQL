WITH last_30d AS (
    SELECT
        o.user_id,
        COUNT(*)::int AS orders_last_30d
    FROM orders AS o
    WHERE o.created_at >= NOW() - INTERVAL '30 days'
      AND o.created_at < NOW()
    GROUP BY o.user_id
), prev_30d AS (
    SELECT
        o.user_id,
        COUNT(*)::int AS orders_prev_30d
    FROM orders AS o
    WHERE o.created_at >= NOW() - INTERVAL '60 days'
      AND o.created_at < NOW() - INTERVAL '30 days'
    GROUP BY o.user_id
)
SELECT
    u.user_id,
    COALESCE(l.orders_last_30d, 0) AS orders_last_30d,
    COALESCE(p.orders_prev_30d, 0) AS orders_prev_30d
FROM users AS u
LEFT JOIN last_30d AS l
    ON l.user_id = u.user_id
LEFT JOIN prev_30d AS p
    ON p.user_id = u.user_id
WHERE COALESCE(l.orders_last_30d, 0) < COALESCE(p.orders_prev_30d, 0)
ORDER BY user_id;
