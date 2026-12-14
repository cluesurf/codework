MAIN
  DEFINE price, updated INTEGER

  LET price = 50
  LET updated = addTenLocally(price)
  DISPLAY "updated=", updated, " price=", price
END MAIN

FUNCTION addTenLocally(amount)
  DEFINE amount INTEGER
  LET amount = amount + 10
  RETURN amount
END FUNCTION
