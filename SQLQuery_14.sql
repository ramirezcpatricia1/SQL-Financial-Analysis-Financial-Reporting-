SELECT GL. * , Country,Account from GL
JOIN Territory on GL.Territory_key = Territory.Territory_key
JOIN COA on GL.Account_key = COA.Account_key
JOIN calendar on Gl.[Date] = Calendar.[Date]




