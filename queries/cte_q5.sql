WITH user_totals AS (
    SELECT
        user_id,
        SUM(amount) AS lifetime_total_spend
    FROM orders
    GROUP BY user_id
)
SELECT
    o.order_id,
    o.user_id,
    o.amount,
    ROUND((o.amount / NULLIF(ut.lifetime_total_spend, 0)) * 100, 2)::numeric(12,2) AS lifetime_share_pct
FROM orders AS o
JOIN user_totals AS ut
    ON ut.user_id = o.user_id
ORDER BY o.user_id, o.created_at, o.order_id;
