Imports System

Module Program
    Function SumPair(a As Integer, b As Integer) As Integer
        Dim left As Integer = a + 1
        Dim right As Integer = b + 1
        Return left + right
    End Function

    Sub Main()
        Console.WriteLine(SumPair(3, 4))
        Console.WriteLine(SumPair(0, 0))
    End Sub
End Module
