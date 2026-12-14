Imports System

Module Program
    Function SumAll(ParamArray values() As Integer) As Integer
        Dim total As Integer = 0
        For Each value As Integer In values
            total += value
        Next
        Return total
    End Function

    Sub Main()
        Console.WriteLine(SumAll(1, 2, 3, 4))
        Console.WriteLine(SumAll())
    End Sub
End Module
