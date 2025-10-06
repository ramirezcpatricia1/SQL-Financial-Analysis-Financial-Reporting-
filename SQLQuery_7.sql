SELECT Account_key,  [2018] , [2019] ,[2020]
from(
SELECT Account_key, year(date) as Year, amount from GL ) as table1

pivot(
    sum(Amount) for Year in ( [2018] , [2019] ,[2020])) as table2
order by Account_key


