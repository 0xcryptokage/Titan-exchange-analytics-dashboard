SELECT 
    date_trunc('Day',block_time) AS DAY,
    project AS amm,
    sum(amount_usd) as volume,
    COUNT(distinct trader_id) as traders
FROM dex_solana.trades 
    WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
    AND block_time >= NOW() - INTERVAL '30' DAY
group by 1,2
