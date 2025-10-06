SELECT 
CAST([gross_profit] AS DECIMAL(18,4)) / NULLIF(CAST([sales] AS DECIMAL(18,4)),0) *100 AS GP_margin_percent

from PLvalues1
