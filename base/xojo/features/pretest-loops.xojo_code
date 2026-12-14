Function Halvings(n As Integer) As Integer
  Var count As Integer = 0
  While n > 1
    n = n \ 2
    count = count + 1
  Wend
  Return count
End Function
