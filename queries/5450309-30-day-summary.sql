SELECT
    date_trunc('Day',block_time) AS DAY,
    SUM(amount_usd) as volume,
    COUNT(*) As swaps,
    COUNT(DISTINCT trader_id) AS traders
FROM dex_solana.trades
    WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
    AND block_time >= NOW() - INTERVAL '30' Day
GROUP BY 1 
