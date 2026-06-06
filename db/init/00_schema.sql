CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP MATERIALIZED VIEW IF EXISTS daily_revenue_stats;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    cohort_month DATE NOT NULL,
    referred_by INT NULL
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    user_id INT,
    product_id INT NOT NULL,
    amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    status VARCHAR(32) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
