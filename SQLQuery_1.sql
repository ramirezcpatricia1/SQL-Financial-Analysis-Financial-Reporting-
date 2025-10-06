select [Date], 
DATEPART(YEAR, [Date]) as 'Year',
DATEPART(QUARTER, [Date]) as 'Quarter',
DATEPART(MONTH, [Date]) as 'Month',
DATEPART(DAY, [Date]) as 'DayofMonth',
DATEPART(dayofyear, [Date]) as 'dayofyear',
DATEPART(WEEK, date) as 'weeknumber',
DATEPART(weekday, [Date]) as 'weekday'

from Calendar