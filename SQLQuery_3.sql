SELECT Territory_key, Account_key, sum(Amount) as 'Amount' 
from GL 
where Account_key = 210
group BY  Territory_key, Account_key order BY Territory_key, Account_key