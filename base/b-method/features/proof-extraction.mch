MACHINE MaxNat
OPERATIONS
  res <-- max_nat(a, b) =
  PRE a : NAT & b : NAT
  THEN
    res : (res : NAT & res >= a & res >= b & (res = a or res = b))
  END
END

IMPLEMENTATION MaxNat_i
REFINES MaxNat
OPERATIONS
  res <-- max_nat(a, b) =
  BEGIN
    IF a >= b THEN res := a ELSE res := b END
  END
END
