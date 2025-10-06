select DISTINCT Year(date)country, report, class, subclass, subclass2, account, subaccount, 
sum(amount) OVER(PARTITION BY country, subaccount order by Year(date) ) as Amount

from GL

JOIN COA on GL. account_key = COA.account_key
JOIN Territory on GL.territory_key = Territory.territory_key
where report = 'Balance sheet'