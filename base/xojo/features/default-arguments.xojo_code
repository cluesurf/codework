Function Greet(name As String, punctuation As String = "!") As String
  Return "Hello, " + name + punctuation
End Function

Function TestGreet() As Boolean
  Var first As String = Greet("Ada")
  Var second As String = Greet("Ada", "?")
  Return (first = "Hello, Ada!") And (second = "Hello, Ada?")
End Function
