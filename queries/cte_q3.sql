WITH first_orders AS (
    SELECT DISTINCT ON (user_id)
        user_id,
        created_at AS first_order_date,
        amount AS first_order_amount
    FROM orders
    ORDER BY user_id, created_at, order_id
), last_orders AS (
    SELECT DISTINCT ON (user_id)
        user_id,
        created_at AS last_order_date,
        amount AS last_order_amount
    FROM orders
    ORDER BY user_id, created_at DESC, order_id DESC
)
SELECT
    u.user_id,
    fo.first_order_date,
    lo.last_order_date,
    fo.first_order_amount,
    lo.last_order_amount
FROM users AS u
LEFT JOIN first_orders AS fo
    ON fo.user_id = u.user_id
LEFT JOIN last_orders AS lo
    ON lo.user_id = u.user_id
ORDER BY u.user_id;
