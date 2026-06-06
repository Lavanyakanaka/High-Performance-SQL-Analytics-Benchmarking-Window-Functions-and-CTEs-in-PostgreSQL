WITH per_user_spend AS (
    SELECT
        u.cohort_month,
        u.user_id,
        COALESCE(SUM(o.amount), 0)::numeric(18,2) AS total_spend
    FROM users AS u
    LEFT JOIN orders AS o
        ON o.user_id = u.user_id
    GROUP BY u.cohort_month, u.user_id
), ranked AS (
    SELECT
        cohort_month,
        user_id,
        total_spend,
        ROW_NUMBER() OVER (
            PARTITION BY cohort_month
            ORDER BY total_spend DESC, user_id
        ) AS rank_in_cohort
    FROM per_user_spend
)
SELECT
    cohort_month,
    user_id,
    total_spend,
    rank_in_cohort
FROM ranked
WHERE rank_in_cohort <= 10
ORDER BY cohort_month, rank_in_cohort, user_id;
