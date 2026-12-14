Function CountDigits(n As Integer) As Integer
  Var digits As Integer = 0
  Do
    n = n \ 10
    digits = digits + 1
  Loop Until n = 0
  Return digits
End Function
