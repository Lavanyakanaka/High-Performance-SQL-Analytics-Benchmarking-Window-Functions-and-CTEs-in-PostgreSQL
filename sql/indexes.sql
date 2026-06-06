CREATE INDEX IF NOT EXISTS idx_orders_user_created_at ON orders (user_id, created_at);
CREATE INDEX IF NOT EXISTS idx_users_cohort_month ON users (cohort_month);

ANALYZE users;
ANALYZE orders;
