Imports System

Module Program
    Private ReadOnly total As Integer = 10

    Function BlockScopeDemo() As (Integer, Integer)
        Dim innerTotal As Integer = 0
        If True Then
            Dim total As Integer = 25
            innerTotal = total
        End If
        Return (innerTotal, total)
    End Function

    Sub Main()
        Dim pair = BlockScopeDemo()
        Console.WriteLine($"({pair.Item1}, {pair.Item2})")
    End Sub
End Module
