SELECT
    date_trunc('hour',block_time) AS HOUR,
    SUM(amount_usd) as volume,
    COUNT(*) As swaps,
    COUNT(DISTINCT trader_id) AS traders
FROM dex_solana.trades
    WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
    AND block_time >= NOW() - INTERVAL '24' HOUR
GROUP BY 1
