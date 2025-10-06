CREATE VIEW Finvalues AS


Select BSvalues1.*, PLvalues.Sales, PLvalues.gross_profit, PLvalues.operating_profit, PLvalues.net_profit, PLvalues.EBITDA, PLvalues.PBIT, PLvalues.cost_of_sales, PLvalues.Interest_Expense
from BSvalues1
JOIN PLvalues on BSvalues1.country = PLvalues.country AND BSvalues1.Year = PLvalues.Year



  

 
