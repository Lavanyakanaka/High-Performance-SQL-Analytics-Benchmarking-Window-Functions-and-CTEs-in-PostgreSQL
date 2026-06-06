WITH order_periods AS (
    SELECT
        u.user_id,
        0 AS period_index,
        COUNT(o.order_id) AS order_count
    FROM users AS u
    LEFT JOIN orders AS o
        ON o.user_id = u.user_id
       AND o.created_at >= NOW() - INTERVAL '60 days'
       AND o.created_at < NOW() - INTERVAL '30 days'
    GROUP BY u.user_id
    UNION ALL
    SELECT
        u.user_id,
        1 AS period_index,
        COUNT(o.order_id) AS order_count
    FROM users AS u
    LEFT JOIN orders AS o
        ON o.user_id = u.user_id
       AND o.created_at >= NOW() - INTERVAL '30 days'
       AND o.created_at < NOW()
    GROUP BY u.user_id
), lagged AS (
    SELECT
        user_id,
        period_index,
        order_count,
        LAG(order_count) OVER (
            PARTITION BY user_id
            ORDER BY period_index
        ) AS orders_prev_30d
    FROM order_periods
)
SELECT
    user_id,
    order_count AS orders_last_30d,
    orders_prev_30d
FROM lagged
WHERE period_index = 1
  AND order_count < orders_prev_30d
ORDER BY user_id;
