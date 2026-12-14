Sub SwapValues(ByRef left As Integer, ByRef right As Integer)
  Var temp As Integer = left
  left = right
  right = temp
End Sub

Function TestSwap() As Boolean
  Var alpha As Integer = 10
  Var beta As Integer = 25
  SwapValues(alpha, beta)
  Return (alpha = 25) And (beta = 10)
End Function
