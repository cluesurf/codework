mp def safeDiv (a : UInt64) (b : UInt64) requires b != 0 : UInt64 :=
  a / b

mp def checkedDiv (a : UInt64) (b : UInt64) : UInt64 :=
  if b != 0 then
    safeDiv a b
  else
    0

#eval (checkedDiv 20 4, checkedDiv 20 0)
