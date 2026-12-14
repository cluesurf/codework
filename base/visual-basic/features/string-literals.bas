Option Explicit

Public Sub Main()
    Dim Greeting As String
    Greeting = "Hello, ""world""" & vbLf
    Debug.Print Len(Greeting) ' 15
    Debug.Print Right$(Greeting, 1) = vbLf ' True
End Sub
