Imports System

Module Program
    ' Built-in \ truncates toward zero (-7 \ 2 = -3); Math.Floor rounds toward -Infinity.
    Function FloorDiv(dividend As Integer, divisor As Integer) As Integer
        Return CInt(Math.Floor(dividend / divisor))
    End Function

    Sub Main()
        Console.WriteLine($"floor(7,2)={FloorDiv(7, 2)}, floor(-7,2)={FloorDiv(-7, 2)}, floor(-7,-2)={FloorDiv(-7, -2)}")
        Console.WriteLine($"truncate(-7 \ 2)={-7 \ 2}")
    End Sub
End Module
