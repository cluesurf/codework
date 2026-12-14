MODULE StaticTyping;

PROCEDURE LineTotal (unitPrice, quantity: INTEGER): INTEGER =
BEGIN
  RETURN unitPrice * quantity;
END LineTotal;

BEGIN
  EVAL LineTotal (15, 3);
END StaticTyping.
