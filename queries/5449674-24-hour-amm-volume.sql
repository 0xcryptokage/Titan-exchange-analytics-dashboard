SELECT 
    date_trunc('hour',block_time) AS hour,
    project as amm,
    sum(amount_usd) as volume,
    COUNT(distinct trader_id) as traders
FROM dex_solana.trades 
    WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
    AND block_time >= now() - INTERVAL '24' hour
group by 1,2
