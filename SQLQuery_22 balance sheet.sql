select country, report, class, subclass, subclass2, account, subaccount, [2018], [2019], [2020]
from
(

select DISTINCT Year(date) as YEAR, country, report, class, subclass, subclass2, account, subaccount, 
sum(amount) OVER(PARTITION BY country, subaccount order by Year(date) ) as Amount

from GL

JOIN COA on GL. account_key = COA.account_key
JOIN Territory on GL.territory_key = Territory.territory_key
where report = 'Balance sheet') as table1

PIVOT(SUM(amount) FOR [YEAR] IN ([2018], [2019], [2020])) AS table2