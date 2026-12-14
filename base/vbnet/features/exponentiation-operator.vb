Imports System

Module Program
    Sub Main()
        ' VB.NET ^ is left-associative and binds tighter than unary minus.
        Dim rightGrouped As Double = 2 ^ (3 ^ 2)
        Dim leftGrouped As Double = 2 ^ 3 ^ 2
        Dim negatedPower As Double = -2 ^ 2
        Dim simplePower As Double = 3 ^ 4
        Console.WriteLine($"2^(3^2)={rightGrouped}, 2^3^2={leftGrouped}, -2^2={negatedPower}, 3^4={simplePower}")
    End Sub
End Module
