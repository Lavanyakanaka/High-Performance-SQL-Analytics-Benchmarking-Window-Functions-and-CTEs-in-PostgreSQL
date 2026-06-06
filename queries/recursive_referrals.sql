WITH top_users AS (
    SELECT
        u.user_id,
        COUNT(o.order_id) AS order_count
    FROM users AS u
    JOIN orders AS o
        ON o.user_id = u.user_id
    GROUP BY u.user_id
    ORDER BY order_count DESC, u.user_id
    LIMIT 100
), referral_chain AS (
    SELECT
        tu.user_id AS root_user_id,
        tu.user_id,
        u.referred_by,
        1 AS chain_depth,
        ARRAY[tu.user_id] AS path
    FROM top_users AS tu
    JOIN users AS u
        ON u.user_id = tu.user_id
    UNION ALL
    SELECT
        rc.root_user_id,
        u.user_id,
        u.referred_by,
        rc.chain_depth + 1,
        rc.path || u.user_id
    FROM referral_chain AS rc
    JOIN users AS u
        ON u.user_id = rc.referred_by
    WHERE rc.referred_by IS NOT NULL
      AND NOT u.user_id = ANY(rc.path)
)
SELECT
    root_user_id AS user_id,
    MAX(chain_depth) AS chain_depth
FROM referral_chain
GROUP BY root_user_id
ORDER BY chain_depth DESC, user_id;
