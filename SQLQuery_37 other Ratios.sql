SELECT country, Year(date) AS Year,
    SUM(CASE when Subclass = 'sales' then amount else 0 END) as 'sales',
    SUM(CASE when Class = 'Trading account' then amount else 0 END) as 'gross_profit',
    SUM(CASE when Subclass = 'Sales' or Subclass = 'Cost of Sales' or Subclass = 'Operating Expenses' then amount else 0 END) as 'EBITDA',
    SUM(CASE when Class = 'Trading account' or Class = 'Operating account' then amount else 0 END) as 'operating_profit',
    SUM(CASE when Class = 'Trading account' or Class = 'Operating account' or Class ='Non-operating' then amount else 0 END) as 'PBIT',
    SUM(CASE when Report = 'Profit and loss' then amount else 0 END) as 'net_profit',
    SUM(CASE when Subclass = 'Cost of Sales' then amount else 0 END) as 'cost_of_sales',
    SUM(CASE when Subclass = 'Interest Expense' then amount else 0 END) as 'Interest_Expense'

from GL
JOIN COA on GL.account_key = COA.account_key
JOIN Territory ON GL.territory_key = Territory.territory_key
GROUP BY Year(date), country 

    