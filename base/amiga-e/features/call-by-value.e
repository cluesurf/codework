PROC addTenLocally(amount)
  amount := amount + 10
ENDPROC amount

PROC demo()
  DEF price = 50, returned
  returned := addTenLocally(price)
ENDPROC returned, price
