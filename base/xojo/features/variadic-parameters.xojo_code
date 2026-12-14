Function SumAll(ParamArray values As Integer) As Integer
  Var total As Integer = 0
  For Each value As Integer In values
    total = total + value
  Next
  Return total
End Function

Function TestSumAll() As Boolean
  Return SumAll(1, 2, 3, 4) = 10
End Function
