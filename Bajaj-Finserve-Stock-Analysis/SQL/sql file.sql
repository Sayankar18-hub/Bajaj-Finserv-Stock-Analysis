DROP TABLE IF EXISTS bajaj_stock CASCADE;

CREATE TABLE bajaj_stock (
    trade_date          DATE           PRIMARY KEY,
    symbol              VARCHAR(20)    NOT NULL,
    open_price          NUMERIC(10,2)  NOT NULL,
    high_price          NUMERIC(10,2)  NOT NULL,
    low_price           NUMERIC(10,2)  NOT NULL,
    close_price         NUMERIC(10,2)  NOT NULL,
    vwap                NUMERIC(10,2),
    volume              BIGINT         NOT NULL,
    deliverable_volume  BIGINT,
    deliverable_pct     NUMERIC(6,4)
);
SELECT COUNT(*) AS total_rows, MIN(trade_date) AS first_date, MAX(trade_date) AS last_date
FROM bajaj_stock;
SELECT EXTRACT(YEAR FROM trade_date)::INT AS year,
       COUNT(*)                           AS trading_days,
       ROUND(AVG(close_price),2)          AS avg_close,
       MIN(low_price)                     AS year_low,
       MAX(high_price)                    AS year_high,
       SUM(volume)                        AS total_volume
FROM bajaj_stock
GROUP BY 1
ORDER BY 1;
WITH year_end AS (
    SELECT DISTINCT ON (EXTRACT(YEAR FROM trade_date))
           EXTRACT(YEAR FROM trade_date)::INT AS year,
           close_price AS year_close
    FROM bajaj_stock
    ORDER BY EXTRACT(YEAR FROM trade_date), trade_date DESC
)
SELECT year, year_close,
       ROUND((year_close - LAG(year_close) OVER (ORDER BY year))
             / LAG(year_close) OVER (ORDER BY year) * 100, 2) AS yoy_return_pct
FROM year_end
ORDER BY year;
SELECT MAX(close_price) FILTER (WHERE trade_date BETWEEN '2020-01-01' AND '2020-02-28') AS pre_crash_peak,
       MIN(close_price) FILTER (WHERE trade_date BETWEEN '2020-03-01' AND '2020-04-30') AS crash_low
FROM bajaj_stock;
CREATE OR REPLACE VIEW vw_daily_metrics AS
SELECT trade_date,
       EXTRACT(YEAR  FROM trade_date)::INT   AS year,
       EXTRACT(MONTH FROM trade_date)::INT   AS month_num,
       TO_CHAR(trade_date,'Mon')             AS month_name,
       EXTRACT(QUARTER FROM trade_date)::INT AS quarter,
       open_price, high_price, low_price, close_price, vwap,
       volume, deliverable_volume,
       ROUND(deliverable_pct*100,2)          AS deliverable_pct,
       ROUND((close_price - LAG(close_price) OVER (ORDER BY trade_date))
             / LAG(close_price) OVER (ORDER BY trade_date) * 100, 2) AS daily_return_pct,
       ROUND((high_price - low_price) / low_price * 100, 2)          AS intraday_range_pct,
       ROUND(AVG(close_price) OVER (ORDER BY trade_date ROWS BETWEEN 19  PRECEDING AND CURRENT ROW),2) AS ma_20,
       ROUND(AVG(close_price) OVER (ORDER BY trade_date ROWS BETWEEN 49  PRECEDING AND CURRENT ROW),2) AS ma_50,
       ROUND(AVG(close_price) OVER (ORDER BY trade_date ROWS BETWEEN 199 PRECEDING AND CURRENT ROW),2) AS ma_200
FROM bajaj_stock;

CREATE OR REPLACE VIEW vw_yearly_summary AS
SELECT EXTRACT(YEAR FROM trade_date)::INT AS year,
       COUNT(*)                           AS trading_days,
       ROUND(AVG(close_price),2)          AS avg_close,
       MIN(low_price)                     AS year_low,
       MAX(high_price)                    AS year_high,
       SUM(volume)                        AS total_volume,
       ROUND(AVG(deliverable_pct)*100,2)  AS avg_deliverable_pct
FROM bajaj_stock
GROUP BY 1;

SELECT * FROM vw_daily_metrics ORDER BY trade_date DESC LIMIT 5;

CREATE OR REPLACE VIEW vw_yearly_summary AS
SELECT EXTRACT(YEAR FROM trade_date)::INT AS year,
       COUNT(*)                           AS trading_days,
       ROUND(AVG(close_price),2)          AS avg_close,
       MIN(low_price)                     AS year_low,
       MAX(high_price)                    AS year_high,
       SUM(volume)                        AS total_volume,
       ROUND(AVG(deliverable_pct)*100,2)  AS avg_deliverable_pct
FROM bajaj_stock
GROUP BY 1;