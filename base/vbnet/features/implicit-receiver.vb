Imports System

Public Class Counter
    Public Value As Integer

    Public Sub New(initialValue As Integer)
        Value = initialValue
    End Sub

    Public Sub Add(delta As Integer)
        Value += delta
    End Sub
End Class

Module Program
    Sub Main()
        Dim counter As New Counter(10)
        With counter
            .Add(5)
            .Add(3)
        End With
        Console.WriteLine(counter.Value)
    End Sub
End Module
