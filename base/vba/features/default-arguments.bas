Option Explicit

Public Function Greet(ByVal name As String, Optional ByVal punctuation As String = "!") As String
    Greet = "Hello, " & name & punctuation
End Function

Public Sub DemoGreet()
    Debug.Print Greet("Ada")       ' Hello, Ada!
    Debug.Print Greet("Ada", "?")  ' Hello, Ada?
End Sub
