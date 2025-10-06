SELECT territory_key, account_key,
    sum(CASE when year(date) = 2018 then amount else 0 end) as '2018',
    sum(CASE when year(date) = 2019 then amount else 0 end) as '2019',
    sum(CASE when year(date) = 2020 then amount else 0 end) as '2020'

from GL
group by territory_key, account_key
order by territory_key, account_key