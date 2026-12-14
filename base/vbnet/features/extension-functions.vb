Imports System
Imports System.Runtime.CompilerServices

Module StringExtensions
    <Extension()>
    Public Function Words(text As String) As String()
        Return text.Split(" "c, StringSplitOptions.RemoveEmptyEntries)
    End Function
End Module

Module Program
    Sub Main()
        Dim parts As String() = "alpha beta gamma".Words()
        Console.WriteLine(String.Join(", ", parts))
    End Sub
End Module
