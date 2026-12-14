Function ParsePositive(text As String) As Integer
  Var value As Integer = text.ToInteger
  If value <= 0 Then
    Raise New InvalidArgumentException
  End If
  Return value
End Function

Function SafeParse(text As String) As Integer
  Try
    Return ParsePositive(text)
  Catch err As InvalidArgumentException
    Return 0
  End Try
End Function
