Function ClassifySign(n As Integer) As String
  If n > 0 Then
    Return "positive"
  ElseIf n < 0 Then
    Return "negative"
  Else
    Return "zero"
  End If
End Function
