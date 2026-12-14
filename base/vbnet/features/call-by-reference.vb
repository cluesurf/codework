Imports System

Module Program
    Sub SwapValues(ByRef left As Integer, ByRef right As Integer)
        Dim previous As Integer = left
        left = right
        right = previous
    End Sub

    Sub Main()
        Dim alpha As Integer = 10
        Dim beta As Integer = 25
        SwapValues(alpha, beta)
        Console.WriteLine($"alpha={alpha}, beta={beta}")
    End Sub
End Module
