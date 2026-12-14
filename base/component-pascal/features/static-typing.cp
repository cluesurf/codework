MODULE StaticTyping;

  PROCEDURE LineTotal* (unitPrice, quantity: INTEGER): INTEGER;
  BEGIN
    RETURN unitPrice * quantity
  END LineTotal;

  PROCEDURE Sample* (): INTEGER;
  BEGIN
    RETURN LineTotal(15, 3)
  END Sample;

END StaticTyping.
