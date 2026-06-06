WITH new_orders AS (
    INSERT INTO orders (order_id, user_id, product_id, amount, status, created_at, updated_at)
    SELECT
        gen_random_uuid(),
        LEAST(200000, GREATEST(1, floor((random() ^ 3) * 200000)::int + 1)),
        floor(random() * 5000)::int + 1,
        ROUND((10 + (random() * 990))::numeric, 2),
        (ARRAY['pending', 'paid', 'shipped', 'cancelled', 'refunded'])[floor(random() * 5)::int + 1],
        NOW(),
        NOW()
    FROM generate_series(1, 10000)
    RETURNING 1
)
SELECT COUNT(*) AS inserted_orders
FROM new_orders;

REFRESH MATERIALIZED VIEW daily_revenue_stats;
