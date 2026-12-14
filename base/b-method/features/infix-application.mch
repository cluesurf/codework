MACHINE DividesInfix
CONSTANTS divides
PROPERTIES
  divides : NAT1 <-> NAT &
  divides = { a, b | a : NAT1 & b : NAT & b mod a = 0 }
OPERATIONS
  ok <-- checkDivides =
  BEGIN
    ok := bool((3 |-> 12) : divides)
  END
END
