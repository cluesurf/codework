MACHINE LineItem
OPERATIONS
  total <-- lineTotal(unitPrice, quantity) =
  PRE unitPrice : INT & quantity : INT
  THEN
    total := unitPrice * quantity
  END
END
