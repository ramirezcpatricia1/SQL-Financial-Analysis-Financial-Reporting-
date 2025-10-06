SELECT distinct Year([date]) as Year, territory_key, account_key,
sum(Amount) over(partition by territory_key, account_key  order by  Year([date])) as Amount

FROM GL
order by  Year([date])