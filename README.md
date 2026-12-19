# Titan Exchange Analytics Dashboard

The dashboard was originally built in **2025**. This repository archives its original DuneSQL in **December 2026**: **15 queries powering 35 charts**.

[View the original dashboard on Dune](https://dune.com/0xckg/titan-exchange-meta-dex-aggregator). This repository contains the SQL, not cached chart results. The Dune dashboard may require a refresh to display results. No queries were rerun to create this archive.

## What the dashboard tracks

Titan Exchange is a Solana meta-aggregator. This dashboard covers only swaps attributed to **Titan’s Argos v1** routing program in Dune’s `dex_solana.trades` dataset. It does not include Titan orders routed through other aggregators when those trades are not attributed to Argos v1. The totals are for Argos v1, not all Titan activity.

**Argos v1 program address (Solana):** `T1TANpTeScyeqVzzgNViGDNrkQ6qHz9KrSBS4aNXvGT`

The dashboard shows USD swap volume, swap counts, and unique traders across 24-hour, 7-day, 30-day, and all-time views. It also breaks down activity by AMM and trading pair and shows trader volume distribution and new versus returning traders.

## Queries and charts

| SQL file | Dune visualizations |
| --- | --- |
| [`all-time-and-24-hour-kpis`](queries/5438309-all-time-and-24-hour-kpis.sql) | [Total volume](https://dune.com/queries/5438309/8875327), [Total swaps](https://dune.com/queries/5438309/8875336), [Unique users](https://dune.com/queries/5438309/8875339), [24-hour volume](https://dune.com/queries/5438309/8875342), [24-hour swaps](https://dune.com/queries/5438309/8875368), [24-hour unique users](https://dune.com/queries/5438309/8875402) |
| [`daily-volume`](queries/5438605-daily-volume.sql) | [Daily volume](https://dune.com/queries/5438605/8875789) |
| [`daily-swaps`](queries/5438774-daily-swaps.sql) | [Daily swaps](https://dune.com/queries/5438774/8875963) |
| [`weekly-amm-stats`](queries/5438925-weekly-amm-stats.sql) | [USD volume share by AMM](https://dune.com/queries/5438925/8876209), [Weekly traders by AMM](https://dune.com/queries/5438925/8876298) |
| [`amm-volume`](queries/5444940-amm-volume.sql) | [Volume by AMM](https://dune.com/queries/5444940/8884557) |
| [`pair-volume`](queries/5445653-pair-volume.sql) | [Total pair swaps](https://dune.com/queries/5445653/10051571), [Most traded pair](https://dune.com/queries/5445653/10051563), [Total pair volume](https://dune.com/queries/5445653/10051567), [Pair volume](https://dune.com/queries/5445653/8885602) |
| [`24-hour-summary`](queries/5449364-24-hour-summary.sql) | [Hourly volume](https://dune.com/queries/5449364/8890803), [Hourly swaps](https://dune.com/queries/5449364/8890816), [Hourly traders](https://dune.com/queries/5449364/8890820) |
| [`24-hour-amm-volume`](queries/5449674-24-hour-amm-volume.sql) | [24-hour volume by AMM](https://dune.com/queries/5449674/8891042) |
| [`trader-volume-distribution`](queries/5449803-trader-volume-distribution.sql) | [Trader volume distribution](https://dune.com/queries/5449803/8891424) |
| [`new-and-returning-traders`](queries/5450070-new-and-returning-traders.sql) | [New and returning traders](https://dune.com/queries/5450070/8891622) |
| [`7-and-30-day-kpis`](queries/5450148-7-and-30-day-kpis.sql) | [7-day volume](https://dune.com/queries/5450148/8891742), [7-day swaps](https://dune.com/queries/5450148/8891755), [7-day traders](https://dune.com/queries/5450148/8891764), [30-day volume](https://dune.com/queries/5450148/8891768), [30-day swaps](https://dune.com/queries/5450148/8891777), [30-day traders](https://dune.com/queries/5450148/8891780) |
| [`7-day-summary`](queries/5450215-7-day-summary.sql) | [Daily volume](https://dune.com/queries/5450215/8891846), [Daily swaps](https://dune.com/queries/5450215/8891865), [Daily traders](https://dune.com/queries/5450215/8891881) |
| [`7-day-amm-volume`](queries/5450273-7-day-amm-volume.sql) | [7-day volume by AMM](https://dune.com/queries/5450273/8891937) |
| [`30-day-amm-volume`](queries/5450296-30-day-amm-volume.sql) | [30-day volume by AMM](https://dune.com/queries/5450296/8891956) |
| [`30-day-summary`](queries/5450309-30-day-summary.sql) | [Daily volume](https://dune.com/queries/5450309/8891988), [Daily swaps](https://dune.com/queries/5450309/8891996), [Daily traders](https://dune.com/queries/5450309/8892000) |
