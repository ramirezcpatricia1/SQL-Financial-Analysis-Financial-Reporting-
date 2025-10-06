CREATE VIEW PLvalues1 AS
SELECT Year(date) AS Year,
    SUM(CASE when Subclass = 'sales' then amount else 0 END) as 'sales',
    SUM(CASE when Class = 'Trading account' then amount else 0 END) as 'gross_profit',
    SUM(CASE when Subclass = 'Sales' or Subclass = 'Cost of Sales' or Subclass = 'Operating Expenses' then amount else 0 END) as 'EBITDA',
    SUM(CASE when Class = 'Trading account' or Class = 'Operating account' then amount else 0 END) as 'operating profit',
    SUM(CASE when Class = 'Trading account' or Class = 'Operating account' or Class ='Non-operating' then amount else 0 END) as 'PBIT',
    SUM(CASE when Report = 'Profit and loss' then amount else 0 END) as 'net_profit'

from GL
JOIN COA on GL.account_key = COA.account_key
GROUP BY Year(date)
