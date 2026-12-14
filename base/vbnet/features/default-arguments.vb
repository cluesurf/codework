Imports System

Module Program
    Function Greet(name As String, Optional punctuation As String = "!") As String
        Return $"Hello, {name}{punctuation}"
    End Function

    Sub Main()
        Console.WriteLine(Greet("Ada"))
        Console.WriteLine(Greet("Ada", "?"))
    End Sub
End Module
