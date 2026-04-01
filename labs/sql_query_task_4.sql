SELECT count(*)
FROM "datalake_raw_502718538614_mm_1203148"."crawler_stockdata"
WHERE symbol = 'BTC_USD' and date_format(from_unixtime(transaction_ts),'%Y-%m-%dT%H') ='2020-10-01T11';
-- 343


SELECT count(*)
FROM "datalake_processed_502718538614_mm_1203148"."crawler_stockdata"
WHERE HOUR='11' and DAY='1' and MONTH='10' and YEAR='2020'
and symbol = 'BTC_USD'
order by transaction_date;
-- 343