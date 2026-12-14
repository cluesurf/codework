Option Strict Off
Imports System

Module Program
    Function LoadRaw(flag As Boolean) As Object
        If flag Then Return 21
        Return "bad"
    End Function

    Function DoubleCount(count As Integer) As Integer
        Return count * 2
    End Function

    Sub Main()
        Console.WriteLine(DoubleCount(LoadRaw(True)))
        Try
            Console.WriteLine(DoubleCount(LoadRaw(False)))
        Catch failure As InvalidCastException
            Console.WriteLine($"boundary error: {failure.GetType().Name}")
        End Try
    End Sub
End Module
