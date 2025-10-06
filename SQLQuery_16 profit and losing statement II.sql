SELECT report, class , account, [2018], [2019], [2020]
FROM(
SELECT GL.account_key, report, class , account,  Year(date) as Year, sum(amount) as amount from GL
JOIN COA on GL.account_key = COA.account_key
where report = 'Profit and Loss' 
group by report, class , account, GL.account_key, Year(date)) as table1
PIVOT
(SUM(amount)for Year in ([2018], [2019], [2020])) as table 2



