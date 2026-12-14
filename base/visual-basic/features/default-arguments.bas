Option Explicit

Public Function Greet(ByVal Name As String, Optional ByVal Punctuation As String = "!") As String
    Greet = "Hello, " & Name & Punctuation
End Function

Public Sub Main()
    Debug.Print Greet("Ada")      ' Hello, Ada!
    Debug.Print Greet("Ada", "?") ' Hello, Ada?
End Sub
