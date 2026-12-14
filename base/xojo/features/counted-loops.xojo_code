Function SumOfSquares() As Integer
  Var total As Integer = 0
  For i As Integer = 1 To 5 Step 1
    total = total + (i * i)
  Next
  Return total
End Function
