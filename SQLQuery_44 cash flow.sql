select Rank, Type, Subtype,[2018],[2019],[2020] from
(
select Rank, Type, Subtype, Year(Date) as Year, 
SUM(
    case when valuetype =  'All_FTP' then Amount 
         when valuetype =  'All_FTP_CS' then Amount  * -1
         when valuetype =  'All_FTP_Negative' AND Amount < 0 then Amount
         when valuetype =  'All_FTP_Positive' AND Amount > 0 then Amount
         when valuetype =  'All_FTP_Positive_CS' AND Amount > 0 then Amount * -1
         when valuetype =  'All_FTP_Negative_CS' AND Amount < 0 then Amount * -1
    else 0 END
) as Amount

 from GL
 
 JOIN CF ON GL.account_key = CF.account_key
 WHERE ValueType NOT IN ('Opening_balance' , 'Closing_balance')
 GROUP BY Rank, Type, Subtype, Year(Date)
 ) as table1 
 PIVOT(SUM(Amount) FOR YEAR IN ([2018],[2019],[2020])) AS table2


  

 
