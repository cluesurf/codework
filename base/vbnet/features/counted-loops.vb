Imports System

Module Program
    Function SumSquares(startValue As Integer, endValue As Integer) As Integer
        Dim total As Integer = 0
        For i As Integer = startValue To endValue Step 1
            total += i * i
        Next
        Return total
    End Function

    Sub Main()
        Console.WriteLine(SumSquares(1, 5))
        Console.WriteLine(SumSquares(1, 3))
    End Sub
End Module
