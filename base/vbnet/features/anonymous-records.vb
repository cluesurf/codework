Option Strict Off
Imports System

Module Program
    Function FormatSummary(entry As Object) As String
        Return $"{entry.Name}: {entry.Score}"
    End Function

    Sub Main()
        Dim entry = New With {Key .Name = "Ada", Key .Score = 95}
        Console.WriteLine(FormatSummary(entry))
    End Sub
End Module
