Function SumWordLengths() As Integer
  Var words() As String = Array("ant", "bear", "cat")
  Var total As Integer = 0
  For Each word As String In words
    total = total + word.Length
  Next
  Return total
End Function
