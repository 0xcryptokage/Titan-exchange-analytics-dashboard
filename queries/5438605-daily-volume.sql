SELECT 
date_trunc('Day',block_time) as Day, 
SUM(amount_usd) as volume
FROM dex_solana.trades
WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
group by 1 
ORDER BY 1 DESC
