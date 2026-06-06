SET synchronous_commit = OFF;

INSERT INTO users (user_id, email, cohort_month, referred_by)
SELECT
    user_id,
    format('user%s@example.com', user_id),
    (date_trunc('month', CURRENT_DATE)::date - (floor(random() * 24)::int * INTERVAL '1 month'))::date,
    CASE
        WHEN user_id > 1 AND random() < 0.68 THEN GREATEST(1, floor((random() ^ 2) * (user_id - 1))::int + 1)
        ELSE NULL
    END
FROM generate_series(1, 200000) AS user_id;

INSERT INTO orders (order_id, user_id, product_id, amount, status, created_at, updated_at)
SELECT
    gen_random_uuid(),
    LEAST(200000, GREATEST(1, floor((random() ^ 3) * 200000)::int + 1)),
    floor(random() * 5000)::int + 1,
    ROUND((10 + (random() * 990))::numeric, 2),
    (ARRAY['pending', 'paid', 'shipped', 'cancelled', 'refunded'])[floor(random() * 5)::int + 1],
    NOW() - (random() * INTERVAL '730 days'),
    NOW() - (random() * INTERVAL '730 days') + (random() * INTERVAL '3 days')
FROM generate_series(1, 1000000);

ALTER TABLE users
    ADD CONSTRAINT users_referred_by_fkey
    FOREIGN KEY (referred_by) REFERENCES users(user_id);

ALTER TABLE orders
    ADD CONSTRAINT orders_user_id_fkey
    FOREIGN KEY (user_id) REFERENCES users(user_id);

ANALYZE users;
ANALYZE orders;
