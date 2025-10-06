SELECT Year(date) AS Year,
    SUM(CASE when subclass = 'sales' then amount else 0 END) as 'sales'



from GL
JOIN COA on GL.account_key = COA.account_key
where subclass= 'sales'
GROUP BY Year(date)
ORDER BY Year(date)