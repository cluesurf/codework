Imports System

Module Program
    Function TotalChars(words As String()) As Integer
        Dim total As Integer = 0
        For Each word As String In words
            total += word.Length
        Next
        Return total
    End Function

    Sub Main()
        Console.WriteLine(TotalChars({"ant", "bear", "cat"}))
        Console.WriteLine(TotalChars(Array.Empty(Of String)()))
    End Sub
End Module
