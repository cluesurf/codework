Imports System

Module Program
    Function RunScore() As Integer
        Dim score As Integer = 10
        score = score + 15
        score = 40
        Return score
    End Function

    Sub Main()
        Console.WriteLine(RunScore())
    End Sub
End Module
