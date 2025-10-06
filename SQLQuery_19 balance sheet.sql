SELECT distinct date territory_key, account_key, sum(Amount) over(partition by territory_key, account_key  order by date) as Amount

FROM GL
order by DATE