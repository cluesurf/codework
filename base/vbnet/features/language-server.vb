' Official Roslyn Language Server (Microsoft.CodeAnalysis.LanguageServer / .NET Dev Kit)
' Hover on Greet reports: Function Greet(name As String) As String
Imports System

Module Program
    Function Greet(name As String) As String
        Return $"Hello, {name}!"
    End Function

    Sub Main()
        Console.WriteLine(Greet("Ada"))
    End Sub
End Module
