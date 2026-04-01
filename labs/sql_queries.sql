WITH ranked_dollar_amount AS ( 
    SELECT  
        transaction_ts,
        date_format(from_unixtime(transaction_ts), '%Y-%m-%dT%H') as HourlyBucket,
        symbol, 
        price, 
        amount, 
        dollar_amount, 
        type, 
        trans_id,  
        year, 
        month, 
        day, 
        hour, 
        RANK() OVER ( 
            PARTITION BY date_format(from_unixtime(transaction_ts), '%Y-%m-%dT%H'), type, symbol 
            ORDER BY dollar_amount DESC 
        ) AS rn 
    FROM "AwsDataCatalog"."datalake_raw_502718538614_mm_1203148"."crawler_stockdata"  
) 
SELECT * 
FROM ranked_dollar_amount 
WHERE rn < 2; 