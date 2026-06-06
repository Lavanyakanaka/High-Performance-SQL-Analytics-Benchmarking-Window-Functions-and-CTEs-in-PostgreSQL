WITH ordered_orders AS (
    SELECT
        u.user_id,
        FIRST_VALUE(o.created_at) OVER w AS first_order_date,
        LAST_VALUE(o.created_at) OVER w AS last_order_date,
        FIRST_VALUE(o.amount) OVER w AS first_order_amount,
        LAST_VALUE(o.amount) OVER w AS last_order_amount
    FROM users AS u
    LEFT JOIN orders AS o
        ON o.user_id = u.user_id
    WINDOW w AS (
        PARTITION BY u.user_id
        ORDER BY o.created_at, o.order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    )
)
SELECT DISTINCT
    user_id,
    first_order_date,
    last_order_date,
    first_order_amount,
    last_order_amount
FROM ordered_orders
ORDER BY user_id;
