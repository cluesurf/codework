Interface Greeter
  Function Greet(name As String) As String
End Interface

Class FriendlyGreeter Implements Greeter
  Public Function Greet(name As String) As String
    Return "Hello, " + name + "!"
  End Function
End Class

Function SayHello(greeter As Greeter) As String
  Return greeter.Greet("Ada")
End Function
