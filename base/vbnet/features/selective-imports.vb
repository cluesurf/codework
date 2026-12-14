Imports System
Imports Stats.Bounds

Namespace Stats
    Public Module Bounds
        Public Function Min(first As Integer, second As Integer) As Integer
            Return If(first < second, first, second)
        End Function

        Public Function Max(first As Integer, second As Integer) As Integer
            Return If(first > second, first, second)
        End Function
    End Module

    Public Module Signs
        Public Function Abs(value As Integer) As Integer
            Return If(value < 0, -value, value)
        End Function
    End Module
End Namespace

Module Program
    Sub Main()
        Console.WriteLine(Min(3, 7))
        Console.WriteLine(Max(3, 7))
        ' Console.WriteLine(Abs(-3)) ' BC30451: 'Abs' is not declared (only Stats.Bounds was imported).
    End Sub
End Module
