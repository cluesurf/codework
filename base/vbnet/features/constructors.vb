Imports System

Public Class Rectangle
    Public ReadOnly Width As Integer
    Public ReadOnly Height As Integer
    Public ReadOnly Area As Integer

    Public Sub New(width As Integer, height As Integer)
        If width <= 0 OrElse height <= 0 Then
            Throw New ArgumentOutOfRangeException("Dimensions must be positive.")
        End If
        Me.Width = width
        Me.Height = height
        Area = width * height
    End Sub
End Class

Module Program
    Sub Main()
        Dim valid As New Rectangle(3, 6)
        Console.WriteLine($"{valid.Width}x{valid.Height}={valid.Area}")
        Try
            Dim invalid As New Rectangle(-1, 4)
        Catch failure As ArgumentOutOfRangeException
            Console.WriteLine("rejected invalid dimensions")
        End Try
    End Sub
End Module
