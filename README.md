# S&P 500 Financial & Time-Series Analysis (2021–2026)

## Project Overview

This repository contains an introductory financial analysis of the S&P 500 index using daily closing values downloaded from the **FRED** database (Federal Reserve Economic Data).

The project is built in **R** and is aimed at beginners who want to learn:
- How to clean and prepare financial time-series data
- Basic data visualization with ggplot2
- Calculation of daily returns
- Simple linear trend modeling (points & percentage growth)
- Summary statistics and interpretation of market behavior

It serves as both a learning exercise and a reproducible starting point for more advanced time-series or econometric work on equity markets.

## Data

- **Source**: FRED – S&P 500 (Index)
- **Frequency**: Daily (trading days only)
- **Period covered in this dataset**: 2021-03-05 to 2026-03-05
- **Number of trading days**: ≈1,256 (after removing missing values)

## Key Analyses & Findings

1. **Daily returns & overall performance**

   - **Average daily simple return**: **+0.051%** per trading day
   - **Annualized return** (assuming 252 trading days): **≈ +13.0% per year**
   - **Daily volatility** (standard deviation of returns): **≈ 1.06%**
   - **Annualized volatility**: **≈ 16.8%**
   - → Interpretation: This is a respectable compounded return with typical equity-market volatility. The period includes the post-COVID recovery, the 2022 bear market, multiple Fed hiking cycles, and a strong rebound in 2023–2025.

2. **Visual highlights** (see `/plots` folder once you run the code)

   - Time series plot of index level + fitted linear trend
   - Daily return histogram & density (shows fat tails / non-normality)
   - Rolling 252-day annualized return & volatility
