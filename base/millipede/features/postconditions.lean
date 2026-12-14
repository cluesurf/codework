mp def absVal (x : Int64) ensures result >= 0 && (result == x || result == -x) : Int64 :=
  if x < 0 then -x else x

#eval (absVal (-17), absVal 9)
