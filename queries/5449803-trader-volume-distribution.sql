WITH all_traders AS (
    SELECT 
        trader_id,
        SUM(amount_usd) AS volume
    FROM dex_solana.trades
    WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
      AND amount_usd IS NOT NULL
    GROUP BY trader_id
),
bucketed AS (
    SELECT
        trader_id,
        volume,
        FLOOR(POWER(10, FLOOR(LOG(10, 1 + volume)))) AS volume_bucket_lower
    FROM all_traders
)

SELECT
    CONCAT(
        CAST(CAST(volume_bucket_lower AS BIGINT) AS VARCHAR),
        '-',
        CAST(CAST((volume_bucket_lower * 10) - 1 AS BIGINT) AS VARCHAR)
    ) AS volume_range,
    COUNT(*) AS users
FROM bucketed
GROUP BY 
    CONCAT(
        CAST(CAST(volume_bucket_lower AS BIGINT) AS VARCHAR),
        '-',
        CAST(CAST((volume_bucket_lower * 10) - 1 AS BIGINT) AS VARCHAR)
    )
ORDER BY volume_range
