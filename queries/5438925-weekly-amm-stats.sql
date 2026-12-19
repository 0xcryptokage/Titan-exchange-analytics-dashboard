SELECT 
date_trunc('week',block_time) as week,
project as amm,
sum(amount_usd) as volume,
COUNT(distinct trader_id) as traders
FROM dex_solana.trades 
WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
group by 1,2
