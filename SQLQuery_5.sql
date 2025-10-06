Select Year, sum(Amount) as TotalAmount from 
(
SELECT Year(date) as Year, Amount from GL) as table1 
group by Year
order by Year
