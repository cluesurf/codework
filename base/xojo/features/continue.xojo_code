Function SumPositive() As Integer
  Var items() As Integer = Array(3, -1, 4, -2, 5)
  Var total As Integer = 0
  For Each item As Integer In items
    If item < 0 Then
      Continue
    End If
    total = total + item
  Next
  Return total
End Function
