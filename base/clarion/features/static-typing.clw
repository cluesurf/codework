  PROGRAM
  MAP
LineTotal PROCEDURE(LONG unitPrice, LONG quantity),LONG
  END
total LONG

  CODE
  total = LineTotal(15, 3)
  MESSAGE(total)

LineTotal PROCEDURE(LONG unitPrice, LONG quantity)
  CODE
  RETURN unitPrice * quantity
