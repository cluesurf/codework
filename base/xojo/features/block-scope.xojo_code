Function ShadowInBlock() As Integer()
  Var total As Integer = 10
  Var innerTotal As Integer = 0
  If True Then
    Var total As Integer = 25
    innerTotal = total
  End If
  Return Array(innerTotal, total)
End Function
