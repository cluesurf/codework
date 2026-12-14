Function greet(ByVal person As String, ByVal punctuation As String = "!") As String
    Return "Hello, " & person & punctuation
End Function

Print greet("Ada")
Print greet("Ada", "?")
