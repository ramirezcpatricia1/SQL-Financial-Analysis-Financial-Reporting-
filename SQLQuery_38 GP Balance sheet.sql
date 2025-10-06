Select DISTINCT Country, Year(Date) as Year,  
    sum(CASE WHEN Class = 'Assets' then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Assets',
    sum(CASE WHEN subclass2 = 'Current Assets'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Current_assets',
    sum(CASE WHEN subclass2 = 'Non-Current Assets'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'NonCurrent_assets',
    sum(CASE WHEN subclass = 'Liabilities'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Liabilities',
    sum(CASE WHEN subclass2 = 'Current Liabilities'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Current_Liabilities',
    sum(CASE WHEN subclass2 = 'Long Term Liabilities'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'NonCurrent_Liabilities',
    sum(CASE WHEN subclass = 'Owners Equity'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Equity',
    sum(CASE WHEN Class = 'Liabilities and Owners Equity'  then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Liabilities_and_Owners_Equity',
    sum(CASE WHEN Account = 'Inventory' then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Inventory',
    sum(CASE WHEN Subaccount = 'Trade Receivables' then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Trade_Receivables',
    sum(CASE WHEN Account = 'Trade Payables' then Amount else 0 end) over(PARTITION BY Country order by Year(date)) as 'Trade_Payables'




From GL
JOIN COA ON GL. account_key = COA.account_key
JOIN Territory ON GL.territory_key = Territory.territory_key
ORDER BY Country, Year(date)
 
