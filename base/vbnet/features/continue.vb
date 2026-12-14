Imports System

Module Program
    Function SumPositive(items As Integer()) As Integer
        Dim total As Integer = 0
        For Each item As Integer In items
            If item < 0 Then Continue For
            total += item
        Next
        Return total
    End Function

    Sub Main()
        Console.WriteLine(SumPositive({3, -1, 4, -2, 5}))
        Console.WriteLine(SumPositive({-5, -1}))
    End Sub
End Module
