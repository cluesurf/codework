MACHINE AbsSpec
OPERATIONS
  res <-- abs_val(x) =
  PRE x : INT
  THEN
    res : (res : NAT & (res = x or res = -x))
  END
END
