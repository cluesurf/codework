Imports System

Module Program
    Const MAX_RETRIES As Integer = 3

    Function TotalAttempts(extra As Integer) As Integer
        Return MAX_RETRIES + extra
    End Function

    Sub Main()
        Console.WriteLine(TotalAttempts(2))
    End Sub
End Module
