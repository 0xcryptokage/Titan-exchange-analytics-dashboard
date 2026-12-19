SELECT 
date_trunc('Day',block_time) as Day, 
COUNT(*) as swaps
FROM dex_solana.trades
WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
group by 1 
ORDER BY 1 DESC
