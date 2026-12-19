SELECT
SUM(amount_usd) AS volume,
COUNT(*) AS swaps,
COUNT(DISTINCT trader_id) AS traders,
SUM(case when block_time >= now() - interval '24' hour then amount_usd else null end) as volume_24,
SUM(case when block_time >= now() - interval '24' hour THEN 1 ELSE NULL END) as swaps_24,
COUNT(distinct case when block_time >= now() - interval '24' hour then trader_id else null end) as traders_24
FROM dex_solana.trades
WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
