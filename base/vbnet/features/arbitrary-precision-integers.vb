Imports System
Imports System.Numerics

Module Program
    Function Factorial(limit As Integer) As BigInteger
        Dim product As BigInteger = BigInteger.One
        For factor As Integer = 2 To limit
            product *= factor
        Next
        Return product
    End Function

    Sub Main()
        Console.WriteLine(BigInteger.Pow(2, 100))
        Console.WriteLine(Factorial(30))
    End Sub
End Module
