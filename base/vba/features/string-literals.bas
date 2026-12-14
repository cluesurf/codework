Option Explicit

Public Function BuildGreeting() As String
    Dim greeting As String
    greeting = "Hello, ""world""" & vbLf
    Debug.Print Len(greeting)
    Debug.Print Right$(greeting, 1) = vbLf
    BuildGreeting = greeting
End Function
