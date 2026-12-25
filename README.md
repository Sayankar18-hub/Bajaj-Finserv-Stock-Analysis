# Bajaj Finserv Stock Analysis (2008-2021)

An end-to-end data analytics project on 13 years of daily Bajaj Finserv (NSE: BAJAJFINSV) stock data.

**Workflow:** Raw CSV (Kaggle) → Python / pandas (cleaning) → PostgreSQL (SQL analysis) → Power BI (dashboard)

## Dashboard

### Page 1: Price Overview
![Page 1](Bajaj-Finserve-Stock-Analysis/images/Screenshot%202026-12-25%20174643.png)
![Page 2](Bajaj-Finserve-Stock-Analysis/images/Screenshot%202026-12-25%20174700.png)

## Dataset
- Source: Kaggle, NSE daily stock data for BAJAJFINSV
- Period: 27 May 2008 to 30 April 2021
- Size after cleaning: 3,200 rows, 10 columns
- Columns: date, symbol, open, high, low, close, vwap, volume, deliverable_volume, deliverable_pct

## Steps

**1. Data cleaning (Python, pandas)**
- Dropped columns not needed: Series, Prev Close, Last, Turnover, Trades
- Renamed columns to simple lowercase names
- Removed the first row (26 May 2008), which was not a normal trading day because of the company demerger
- Checked for missing values and duplicate dates (none found)

**2. SQL analysis (PostgreSQL, VS Code)**
- Created the table `bajaj_stock` and loaded the clean data
- Wrote queries for yearly summary, daily returns, 20/50/200-day moving averages, volatility by year, and trading volume
- Created views for Power BI: daily metrics, monthly summary, yearly summary

**3. Dashboard (Power BI)**
- Cards: Latest Close, All Time High, Total Volume, Average Delivery %
- Charts: average close by year, price with 50-day and 200-day moving averages, volatility by year, total volume by year, average daily return
- Year slicer to filter the dashboard

## Key insights
- The share price grew strongly over the period, with a big rise after 2018.
- Volatility was highest in 2008 (financial crisis) and rose again in 2020 (COVID-19 crash).
- Trading volume reached its peak in 2020.
- On average, about 47% of traded shares were taken for delivery.

## Repository structure
```
Data/        raw and clean CSV files
notebook/    data_cleaning.ipynb (Python cleaning)
SQL/         SQL queries
Power Bi/    Power BI dashboard (.pbix)
images/      dashboard screenshots
```

## Tools used
Python (pandas), PostgreSQL, SQL, VS Code, Power BI, GitHub

## Author
Sayankar
