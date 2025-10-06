select date, amount, report, subaccount
 from GL
join COA on GL.account_key = COA.account_key
order by report






