SELECT country, report, class , account, FORMAT([2018],'N0') as '2018',FORMAT([2019],'N0') as '2019', FORMAT([2020],'N0') as '2020'
FROM(
SELECT country, GL.account_key, report, class , account,  Year(date) as Year, sum(amount) as amount from GL
JOIN COA on GL.account_key = COA.account_key
JOIN Territory ON GL.Territory_key = Territory.Territory_key
where report = 'Profit and Loss'
group by country, report, class , account, GL.account_key, Year(date)) as table1
PIVOT
(SUM(amount)for Year in ([2018], [2019], [2020])) as table2
order by Country


