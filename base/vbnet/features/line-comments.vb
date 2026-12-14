Imports System

Module Program
    ' Returns twice the supplied integer value.
    Function DoubleValue(n As Integer) As Integer
        Return 2 * n ' multiply input by 2
    End Function

    Sub Main()
        Console.WriteLine(DoubleValue(6))
        Console.WriteLine(DoubleValue(-3))
    End Sub
End Module
