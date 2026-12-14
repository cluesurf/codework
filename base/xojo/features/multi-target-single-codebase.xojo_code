Module SharedGreeting
  Public Function Greet(name As String) As String
    Return "Hello, " + name + "!"
  End Function

  Public Function TargetTag() As String
    #If TargetDesktop Then
      Return "desktop"
    #ElseIf TargetWeb Then
      Return "web"
    #Else
      Return "console"
    #EndIf
  End Function
End Module
