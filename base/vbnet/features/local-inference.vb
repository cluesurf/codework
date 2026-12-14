Option Infer On
Imports System

Module Program
    Function Summarize() As Integer
        Dim count = 42
        Dim scores = {1.5, 2.5}
        Return count + scores.Length
    End Function

    Sub Main()
        Console.WriteLine(Summarize())
    End Sub
End Module
