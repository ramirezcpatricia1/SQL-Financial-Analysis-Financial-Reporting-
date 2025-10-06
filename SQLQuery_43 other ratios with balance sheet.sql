Select year,

    CAST(sum(gross_profit) AS DECIMAL(18,4)) / cast(Sum(Sales) AS DECIMAL (18,4)) *100 AS 'GP_Marging',
    CAST(sum(operating_profit) AS DECIMAL(18,4)) / cast(Sum(Sales) AS DECIMAL (18,4)) *100 AS 'Operating_Marging',
    CAST(sum(net_profit) AS DECIMAL(18,4)) / cast(Sum(Sales) AS DECIMAL (18,4)) *100 AS 'Net_Marging',
    CAST(sum(sales) AS DECIMAL(18,4)) / cast(Sum(Assets) AS DECIMAL (18,4)) AS 'Asset_turnover',
    CAST(sum(PBIT) AS DECIMAL(18,4)) / cast(Sum(Equity + NonCurrent_Liabilities) AS DECIMAL (18,4)) AS 'ROCE',
    CAST(sum(net_profit) AS DECIMAL(18,4)) / cast(Sum(Equity) AS DECIMAL (18,4)) AS 'ROE',
    CAST(sum(Liabilities) AS DECIMAL(18,4)) / cast(Sum(Equity) AS DECIMAL (18,4)) AS 'Gearing',
    CAST(sum(Current_assets) AS DECIMAL(18,4)) / cast(Sum(Current_Liabilities) AS DECIMAL (18,4)) AS 'Current_ratio',
    (CAST(sum(Current_assets) AS DECIMAL(18,4))-CAST(sum(Inventory) AS DECIMAL(18,4)) ) / cast(Sum(Current_Liabilities) AS DECIMAL (18,4)) AS 'Quick_ratio',
    CAST(sum(PBIT) AS DECIMAL(18,4)) / cast(Sum(Interest_Expense)* -1 AS DECIMAL (18,4)) AS 'Interes_cover',
    CAST(sum(Inventory) AS DECIMAL(18,4)) / cast(Sum(cost_of_sales)* -1 AS DECIMAL (18,4)) AS 'Inventory_turnover_period',
    (CAST(SUM([Trade_Receivables]) AS DECIMAL(18,4))/ NULLIF(CAST(SUM([Sales]) AS DECIMAL(18,4)),0) * 365) AS 'Receivables_turnover_period',
    CAST(SUM([Trade_Payables]) AS DECIMAL(18,4)) / NULLIF(CAST(SUM([cost_of_sales]) AS DECIMAL(18,4)),0) * 365 AS 'Payables_turnover_period'


from Finvalues
GROUP BY year
ORDER BY Year



  

 
