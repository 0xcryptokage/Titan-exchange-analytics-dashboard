SELECT
  CASE 
    WHEN token_sold_mint_address > token_bought_mint_address THEN 
      COALESCE(token_sold_symbol, SUBSTRING(token_sold_mint_address, 1, 5)) || '-' || 
      COALESCE(token_bought_symbol, SUBSTRING(token_bought_mint_address, 1, 5))
    ELSE 
      COALESCE(token_bought_symbol, SUBSTRING(token_bought_mint_address, 1, 5)) || '-' || 
      COALESCE(token_sold_symbol, SUBSTRING(token_sold_mint_address, 1, 5))
  END AS pair,
  
  COUNT(*) AS swaps,
  COUNT(DISTINCT trader_id) AS traders,
  
  SUM(CASE WHEN block_time >= NOW() - INTERVAL '24' hour THEN amount_usd ELSE NULL END) AS volume_24_hour,
  SUM(CASE WHEN block_time >= NOW() - INTERVAL '7' day THEN amount_usd ELSE NULL END) AS volume_7_day,
  SUM(amount_usd) AS volume_total

FROM dex_solana.trades
WHERE trade_source = 'T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT'
GROUP BY 1
ORDER BY volume_total DESC
