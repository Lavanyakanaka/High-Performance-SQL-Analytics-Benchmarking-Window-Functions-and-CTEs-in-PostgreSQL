WITH per_user_spend AS (
    SELECT
        u.cohort_month,
        u.user_id,
        COALESCE(SUM(o.amount), 0)::numeric(18,2) AS total_spend
    FROM users AS u
    LEFT JOIN orders AS o
        ON o.user_id = u.user_id
    GROUP BY u.cohort_month, u.user_id
), cohorts AS (
    SELECT DISTINCT cohort_month
    FROM per_user_spend
)
SELECT
    c.cohort_month,
    ranked.user_id,
    ranked.total_spend,
    ranked.rank_in_cohort
FROM cohorts AS c
CROSS JOIN LATERAL (
    SELECT
        p.user_id,
        p.total_spend,
        ROW_NUMBER() OVER (ORDER BY p.total_spend DESC, p.user_id) AS rank_in_cohort
    FROM per_user_spend AS p
    WHERE p.cohort_month = c.cohort_month
    ORDER BY p.total_spend DESC, p.user_id
    LIMIT 10
) AS ranked
ORDER BY cohort_month, rank_in_cohort, user_id;
