SELECT GL.account_key, report, class , account,  Year(date) as Year, sum(amount) as amount from GL
JOIN COA on GL.account_key = COA.account_key
where report = 'Profit and Loss' 
group by report, class , account, GL.account_key, Year(date)
order by  GL.account_key


