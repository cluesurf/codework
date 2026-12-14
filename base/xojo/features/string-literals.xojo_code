Function BuildGreeting() As String
  Var greeting As String = "Hello, ""world""" + EndOfLine.UNIX
  If greeting.EndsWith(EndOfLine.UNIX) Then
    Return greeting
  End If
  Return ""
End Function
