CREATE VIEW Finvalues AS


Select BSvalues.*, PLvalues.Sales, PLvalues.gross_profit, PLvalues.operating_profit, PLvalues.net_profit, PLvalues.EBITDA, PLvalues.PBIT, PLvalues.cost_of_sales, PLvalues.Interest_Expense
from BSvalues
JOIN PLvalues on BSvalues.country = PLvalues.country AND BSvalues.Year = PLvalues.Year



  

 
