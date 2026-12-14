' Format Visual Basic source files deterministically using the official .NET formatter:
' dotnet format whitespace
Imports System

Module Program
    Function Greet(name As String) As String
        Return $"Hello, {name}!"
    End Function

    Sub Main()
        Console.WriteLine(Greet("Ada"))
    End Sub
End Module
