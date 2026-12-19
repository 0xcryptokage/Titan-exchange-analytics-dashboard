SELECT
    SUM(case when block_time >= now() - interval '7' Day then amount_usd else null end) as volume_7D,
    SUM(case when block_time >= now() - interval '7' Day THEN 1 ELSE NULL END) as swaps_7D,
    COUNT(distinct case when block_time >= now() - interval '7' Day then trader_id else null end) as traders_7D,
    
    SUM(case when block_time >= now() - interval '30' Day then amount_usd else null end) as volume_30D,
    SUM(case when block_time >= now() - interval '30' Day THEN 1 ELSE NULL END) as swaps_30D,
    COUNT(distinct case when block_time >= now() - interval '30' Day then trader_id else null end) as traders_30D

FROM dex_solana.trades
WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
