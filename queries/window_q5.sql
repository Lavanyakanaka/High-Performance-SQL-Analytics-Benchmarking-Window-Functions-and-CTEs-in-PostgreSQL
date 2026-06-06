SELECT
    order_id,
    user_id,
    amount,
    ROUND(
        (amount / NULLIF(SUM(amount) OVER (PARTITION BY user_id), 0)) * 100,
        2
    )::numeric(12,2) AS lifetime_share_pct
FROM orders
ORDER BY user_id, created_at, order_id;
