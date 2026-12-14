Imports System

Module Program
    Function ParsePositive(text As String) As Integer
        Dim value As Integer = Integer.Parse(text)
        If value <= 0 Then Throw New ArgumentOutOfRangeException(NameOf(text), "Must be positive")
        Return value
    End Function

    Function SafePositive(text As String) As Integer
        Try
            Return ParsePositive(text)
        Catch
            Return 0
        End Try
    End Function

    Sub Main()
        Console.WriteLine(SafePositive("12"))
        Console.WriteLine(SafePositive("-4"))
    End Sub
End Module
