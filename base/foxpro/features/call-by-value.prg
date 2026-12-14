LOCAL price, result
price = 50
result = addTenLocally(price)
? result  && 60
? price   && 50

FUNCTION addTenLocally(amount)
  amount = amount + 10
  RETURN amount
ENDFUNC
