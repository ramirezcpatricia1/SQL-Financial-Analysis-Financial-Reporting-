SELECT [2018] , [2019] ,[2020] FROM
(
SELECT Year(date) as Year, Amount from GL ) AS TABLE1

PIVOT(
    SUM(Amount) for YEAR IN ( [2018] , [2019] ,[2020]) ) AS TABLE2


