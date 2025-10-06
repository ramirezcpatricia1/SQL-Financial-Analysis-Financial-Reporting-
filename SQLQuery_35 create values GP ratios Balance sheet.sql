CREATE VIEW Finvalues AS
Select BSvalues.*, PLvalues2.Sales, PLvalues2.gross_profit, PLvalues2.operating_profit, PLvalues2.net_profit, PLvalues2.EBITDA, PLvalues2.PBIT
from BSvalues
JOIN PLvalues2 on BSvalues.country = PLvalues2.country AND BSvalues.Year = PLvalues2.Year
order by BSvalues.Country, BSvalues.Year


  

 
