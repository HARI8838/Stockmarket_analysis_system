use stock_analysis;
SELECT * FROM stock_analysis.stock_data;

DESCRIBE stock_data;
SELECT * FROM stock_data LIMIT 10;

#top 10 most traded stocks
select company_name,sum(volume) as total_volume from stock_data 
group by company_name order by total_volume desc
limit 10;

#best performing stocks
select company_name, round((max(close_price)-min(close_price))/min(close_price) *100,2) as total_return_percentage from stock_data
group by company_name order by total_return_percentage desc
limit 10;

#most volatile stock
select company_name,
       round(AVG(high_price - low_price),2) as avg_daily_range
from stock_data
group by company_name
order by avg_daily_range desc
limit 10;

#20_date moving average
select company_name,
       trade_date,
       close_price,
       round(AVG(close_price) OVER (
            PARTITION BY company_name
            ORDER BY trade_date
            ROWS BETWEEN 19 PRECEDING AND CURRENT ROW
       ),2) as moving_avg_20
from stock_data;

#high risk
SELECT company_name,
       ROUND(AVG(high_price - low_price),2) AS avg_daily_range
FROM stock_data
GROUP BY company_name
ORDER BY avg_daily_range DESC
LIMIT 10;

#low risk
SELECT company_name,
       ROUND(STDDEV(close_price),2) AS price_volatility
FROM stock_data
GROUP BY company_name
ORDER BY price_volatility ASC
LIMIT 10;

#highest average trading volume
SELECT company_name,
       ROUND(AVG(volume),0) AS avg_volume
FROM stock_data
GROUP BY company_name
ORDER BY avg_volume DESC
LIMIT 10;

#biggest single day gainer
SELECT company_name,
       trade_date,
       ROUND(((close_price - open_price) / open_price) * 100,2) AS daily_gain_percentage
FROM stock_data
ORDER BY daily_gain_percentage DESC
LIMIT 10;

#monthly growth trend
SELECT company_name,
       DATE_FORMAT(trade_date, '%Y-%m') AS month,
       ROUND(AVG(close_price),2) AS avg_monthly_price
FROM stock_data
GROUP BY company_name, month
ORDER BY company_name, month;