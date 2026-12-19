WITH titan_user AS (
    SELECT DISTINCT
        date_trunc('week', block_time) AS week,
        trader_id AS user
    FROM dex_solana.trades
    WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
      AND trader_id IS NOT NULL
)

SELECT 
    week,
    CASE 
        WHEN new_old = 1 THEN 'new'
        ELSE 'old'
    END AS user_type,
    COUNT(*) AS unique_addresses
FROM (
    SELECT
        week,
        user,
        ROW_NUMBER() OVER (PARTITION BY user ORDER BY week ASC) AS new_old
    FROM titan_user
)
GROUP BY week, CASE 
        WHEN new_old = 1 THEN 'new'
        ELSE 'old'
    END
ORDER BY week, CASE 
        WHEN new_old = 1 THEN 'new'
        ELSE 'old'
    END
