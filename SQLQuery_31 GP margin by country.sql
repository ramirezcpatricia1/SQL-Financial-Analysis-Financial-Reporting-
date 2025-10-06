Select Year,
    CAST(sum(gross_profit) AS DECIMAL(18,4)) / cast(Sum(Sales) AS DECIMAL (18,4)) *100 AS 'GP_Marging',
    CAST(sum(operating_profit) AS DECIMAL(18,4)) / cast(Sum(Sales) AS DECIMAL (18,4)) *100 AS 'Operating_Marging',
    CAST(sum(net_profit) AS DECIMAL(18,4)) / cast(Sum(Sales) AS DECIMAL (18,4)) *100 AS 'Net_Marging'

from PLvalues2
GROUP BY Year
