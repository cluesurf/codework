  PROGRAM
  MAP
AddTenLocally PROCEDURE(LONG amount),LONG
  END
price   LONG(50)
updated LONG

  CODE
  updated = AddTenLocally(price)
  MESSAGE('Returned: ' & updated & ' Caller price: ' & price)

AddTenLocally PROCEDURE(LONG amount)
  CODE
  amount = amount + 10
  RETURN amount
